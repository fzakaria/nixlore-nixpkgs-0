From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/scripts/fix-maintainers.pl: replace perl script with python impl
Date: Wed, 28 Oct 2026 09:16:33 +0000
Message-ID: <579979.patch.2de498970128@nixpkgs.nixlore.dev>
In-Reply-To: <579979@nixpkgs.nixlore.dev>
References: <579979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579979/commits/2de498970128ae7cb241d4971124c12486003027
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use batched graphql for faster queries

Assisted-by: Antigravity (Gemini 3.8 Flash high)
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 maintainers/scripts/fix-maintainers.pl |  58 ---------
 maintainers/scripts/fix-maintainers.py | 173 +++++++++++++++++++++++++
 2 files changed, 173 insertions(+), 58 deletions(-)
 delete mode 100755 maintainers/scripts/fix-maintainers.pl
 create mode 100755 maintainers/scripts/fix-maintainers.py

diff --git a/maintainers/scripts/fix-maintainers.pl b/maintainers/scripts/fix-maintainers.pl
deleted file mode 100755
index c953cff5cc48..000000000000
--- a/maintainers/scripts/fix-maintainers.pl
+++ /dev/null
@@ -1,58 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i perl -p perl -p perlPackages.LWP -p perlPackages.LWPProtocolHttps -p perlPackages.LWPUserAgent -p perlPackages.JSON -p perlPackages.PathTiny
-use LWP::UserAgent;
-use JSON;
-use Path::Tiny;
-use strict;
-use warnings;
-
-my $maintainers_list_nix = "../maintainer-list.nix";
-my $maintainers_json = from_json(`nix-instantiate --json --eval --expr 'builtins.fromJSON (builtins.toJSON (import $maintainers_list_nix))'`);
-
-STDOUT->autoflush(1);
-
-my $ua = LWP::UserAgent->new();
-
-if (!defined $ENV{GH_TOKEN}) {
-    die "Set GH_TOKEN before running this script";
-}
-
-keys %$maintainers_json; # reset the internal iterator so a prior each() doesn't affect the loop
-while(my($k, $v) = each %$maintainers_json) {
-    my $current_user = %$v{'github'};
-    if (!defined $current_user) {
-        print "$k has no github handle\n";
-    }
-    my $github_id = %$v{'githubId'};
-    if (!defined $github_id) {
-        print "$k has no githubId\n";
-        next;
-    }
-    my $url = 'https://api.github.com/user/' . $github_id;
-    my $resp = $ua->get(
-        $url,
-        "Authorization" => "Token $ENV{GH_TOKEN}"
-    );
-
-    if ($resp->header("X-RateLimit-Remaining") == 0) {
-        my $ratelimit_reset = $resp->header("X-RateLimit-Reset");
-        print "Request limit exceeded, waiting until " . scalar localtime $ratelimit_reset . "\n";
-        sleep($ratelimit_reset - time() + 5);
-    }
-    if ($resp->code != 200) {
-        print "$k likely deleted their github account\n";
-        next;
-    }
-    my $resp_json = from_json($resp->content);
-    my $api_user = %$resp_json{"login"};
-    if (!defined $current_user) {
-        print "$k is known on github as $api_user.\n";
-    }
-    elsif (lc($current_user) ne lc($api_user)) {
-        print "$k is now known on github as $api_user. Editing maintainer-list.nix…\n";
-        my $file = path($maintainers_list_nix);
-        my $data = $file->slurp_utf8;
-        $data =~ s/github = "$current_user";$/github = "$api_user";/m;
-        $file->spew_utf8($data);
-    }
-}
diff --git a/maintainers/scripts/fix-maintainers.py b/maintainers/scripts/fix-maintainers.py
new file mode 100755
index 000000000000..b12075d69624
--- /dev/null
+++ b/maintainers/scripts/fix-maintainers.py
@@ -0,0 +1,173 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p python3 nix gitMinimal
+import base64
+import concurrent.futures
+import json
+import os
+import re
+import subprocess
+import sys
+import threading
+import time
+import urllib.error
+import urllib.request
+from pathlib import Path
+
+git_root = subprocess.check_output(
+    ["git", "rev-parse", "--show-toplevel"], text=True
+).strip()
+maintainers_list_nix = Path(git_root) / "maintainers/maintainer-list.nix"
+
+if not os.environ.get("GH_TOKEN"):
+    sys.exit(
+        "Set GH_TOKEN before running this script, eg. export GH_TOKEN=$(gh auth token)"
+    )
+token = os.environ.get("GH_TOKEN")
+
+# Load maintainers list into memory as JSON
+out = subprocess.check_output(
+    [
+        "nix-instantiate",
+        "--json",
+        "--eval",
+        "--strict",
+        "--expr",
+        f"builtins.fromJSON (builtins.toJSON (import {maintainers_list_nix.resolve()}))",
+    ]
+)
+maintainers_json = json.loads(out)
+
+file_lock = threading.Lock()
+rate_limit_lock = threading.Lock()
+rate_limit_reset = 0
+
+GRAPHQL_QUERY = """
+query($ids: [ID!]!) {
+  nodes(ids: $ids) {
+    ... on User {
+      login
+    }
+  }
+}
+"""
+
+
+def fetch_batch_graphql(node_ids):
+    global rate_limit_reset
+    req = urllib.request.Request(
+        "https://api.github.com/graphql",
+        data=json.dumps(
+            {"query": GRAPHQL_QUERY, "variables": {"ids": node_ids}}
+        ).encode("utf-8"),
+        headers={
+            "Authorization": f"Bearer {token}",
+            "Content-Type": "application/json",
+            "User-Agent": "nixpkgs-fix-maintainers",
+        },
+    )
+
+    while True:
+        with rate_limit_lock:
+            now = time.time()
+            if rate_limit_reset > now:
+                time.sleep(rate_limit_reset - now)
+
+        try:
+            with urllib.request.urlopen(req, timeout=20) as resp:
+                headers = resp.headers
+                remaining = headers.get("X-RateLimit-Remaining")
+                if remaining == "0":
+                    reset_ts = headers.get("X-RateLimit-Reset")
+                    if reset_ts:
+                        with rate_limit_lock:
+                            rate_limit_reset = int(reset_ts) + 5
+                            print(
+                                f"Request limit exceeded, waiting until {time.ctime(int(reset_ts))}",
+                                flush=True,
+                            )
+
+                data = json.loads(resp.read().decode("utf-8"))
+                return data.get("data", {}).get("nodes", [])
+        except urllib.error.HTTPError as e:
+            remaining = e.headers.get("X-RateLimit-Remaining")
+            if remaining == "0" or e.code == 403:
+                reset_ts = e.headers.get("X-RateLimit-Reset")
+                if reset_ts:
+                    with rate_limit_lock:
+                        rate_limit_reset = int(reset_ts) + 5
+                        print(
+                            f"Request limit exceeded, waiting until {time.ctime(int(reset_ts))}",
+                            flush=True,
+                        )
+                    continue
+            return [None] * len(node_ids)
+        except Exception:
+            return [None] * len(node_ids)
+
+
+def process_batch(batch):
+    node_ids = []
+    for k, v in batch:
+        gid = v.get("githubId")
+        # Global ID encoding: base64("04:User<githubId>")
+        node_id = base64.b64encode(f"04:User{gid}".encode("utf-8")).decode("utf-8")
+        node_ids.append(node_id)
+
+    nodes = fetch_batch_graphql(node_ids)
+
+    for (k, v), node in zip(batch, nodes):
+        current_user = v.get("github")
+        if not node:
+            print(f"{k} likely deleted their github account", flush=True)
+            continue
+
+        api_user = node.get("login")
+        if not api_user:
+            continue
+
+        if current_user is None:
+            print(f"{k} is known on github as {api_user}.", flush=True)
+        elif current_user.lower() != api_user.lower():
+            print(
+                f"{k} is now known on github as {api_user}. Editing maintainer-list.nix…",
+                flush=True,
+            )
+            with file_lock:
+                content = maintainers_list_nix.read_text(encoding="utf-8")
+                new_content, count = re.subn(
+                    rf'github = "{re.escape(current_user)}";$',
+                    f'github = "{api_user}";',
+                    content,
+                    flags=re.MULTILINE,
+                )
+                if count > 0:
+                    maintainers_list_nix.write_text(new_content, encoding="utf-8")
+
+
+def main():
+    valid_maintainers = []
+
+    for k, v in maintainers_json.items():
+        if v.get("github") is None:
+            print(f"{k} has no github handle", flush=True)
+        if v.get("githubId") is None:
+            print(f"{k} has no githubId", flush=True)
+            continue
+        valid_maintainers.append((k, v))
+
+    # Batch into chunks of 100 users per GraphQL request
+    chunk_size = 100
+    batches = [
+        valid_maintainers[i : i + chunk_size]
+        for i in range(0, len(valid_maintainers), chunk_size)
+    ]
+
+    # Run batches with 6 concurrent workers (54 batches total)
+    max_workers = min(6, len(batches)) or 1
+    with concurrent.futures.ThreadPoolExecutor(max_workers=max_workers) as executor:
+        futures = [executor.submit(process_batch, b) for b in batches]
+        concurrent.futures.wait(futures)
+
+
+if __name__ == "__main__":
+    main()
