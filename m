From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/56] fluxer-server: add update script
Date: Wed, 14 Oct 2026 17:11:02 +0000
Message-ID: <574069.patch.60d13516f666@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/60d13516f666608a392302cdbac6b7b06f04ac0a
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/default.nix |  15 +-
 pkgs/servers/web-apps/fluxer/pin.json    |  14 ++
 pkgs/servers/web-apps/fluxer/update.py   | 235 +++++++++++++++++++++++
 3 files changed, 250 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/servers/web-apps/fluxer/pin.json
 create mode 100755 pkgs/servers/web-apps/fluxer/update.py

diff --git a/pkgs/servers/web-apps/fluxer/default.nix b/pkgs/servers/web-apps/fluxer/default.nix
index 059109d8609a..7afabc987777 100644
--- a/pkgs/servers/web-apps/fluxer/default.nix
+++ b/pkgs/servers/web-apps/fluxer/default.nix
@@ -10,20 +10,7 @@
   ...
 }:
 let
-  fluxerHashes = {
-    rev = "fc8b6e4abff1efb4d4c00816de781ec1c758e754";
-    version = "0-unstable-2026-10-24";
-    hash = "sha256-gHD9y3LXcR1TfFREwsBKQa1zufYn3RuyaH+48Z8WUiw=";
-    cargo = {
-      hash = "sha256-mC7Y84XD1GkEPvrQi2sTit3HMRObsDIryfSPmwhf69A=";
-      libFluxcore = "sha256-n9hA0WaUyYpXV9ply8QwUgq4NvmBERIebrfzz2lCd/A=";
-      libFluxwebp = "sha256-zz5JD3jiNCx8FOReZmCm4O2F20s7UbMsfZIM2sIcSS0=";
-      libGuildMemberListNif = "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=";
-      libPushMarkdownPlaintext = "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM=";
-    };
-    pnpm = "sha256-UGGXPujQHtN5xgKxYvYH0NZnB0ozbp0GeVcYf3Aqucw=";
-    rebar = "sha256-rGSvSCUjH+BedJga2Kq2B7diDT5M68l2xmp9hbDD5xI=";
-  };
+  fluxerHashes = lib.importJSON ./pin.json;
   copyCargoDeps =
     deps:
     ''cp -r --no-clobber --no-preserve=mode "${deps}/source-registry-0/." "$out/source-registry-0/"'';
diff --git a/pkgs/servers/web-apps/fluxer/pin.json b/pkgs/servers/web-apps/fluxer/pin.json
new file mode 100644
index 000000000000..eb94fe063d14
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/pin.json
@@ -0,0 +1,14 @@
+{
+  "rev": "fluxer-release@2026.1025.191336",
+  "version": "0-unstable-2026-10-25",
+  "hash": "sha256-EU0Z3W2K80xdBZwacaOEd/53trDJag0sYR7p8A0q4lo=",
+  "cargo": {
+    "hash": "sha256-mC7Y84XD1GkEPvrQi2sTit3HMRObsDIryfSPmwhf69A=",
+    "libFluxcore": "sha256-n9hA0WaUyYpXV9ply8QwUgq4NvmBERIebrfzz2lCd/A=",
+    "libFluxwebp": "sha256-zz5JD3jiNCx8FOReZmCm4O2F20s7UbMsfZIM2sIcSS0=",
+    "libGuildMemberListNif": "sha256-lECOMdkbdWAeL829MrWPWGQI44P+4VMnLIp9Jd+xJJo=",
+    "libPushMarkdownPlaintext": "sha256-9HDcMd1qfIOJPIw6D9bLR4rSfbz8Zv/wz9zQe3PoZjM="
+  },
+  "pnpm": "sha256-NfBDIaBes9qyqRfdTWYwW1bpSn8gqDnCW7y0ycQ2088=",
+  "rebar": "sha256-rGSvSCUjH+BedJga2Kq2B7diDT5M68l2xmp9hbDD5xI="
+}
diff --git a/pkgs/servers/web-apps/fluxer/update.py b/pkgs/servers/web-apps/fluxer/update.py
new file mode 100755
index 000000000000..4c0803ca7fae
--- /dev/null
+++ b/pkgs/servers/web-apps/fluxer/update.py
@@ -0,0 +1,235 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 python3.pkgs.semver nix-prefetch-github
+from urllib.request import Request, urlopen
+import dataclasses
+import subprocess
+import os.path
+import semver
+from typing import (
+    Optional,
+    Dict,
+    List,
+)
+import json
+import os
+import sys
+import argparse
+
+SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
+NIXPKGS = os.path.abspath(os.path.join(SCRIPT_DIR, "../../../../"))
+
+
+OWNER = "fluxerapp"
+REPO = "fluxer"
+
+@dataclasses.dataclass
+class CargoPin:
+    hash: str = ""
+    libFluxcore: str = ""
+    libFluxwebp: str = ""
+    libGuildMemberListNif: str = ""
+    libPushMarkdownPlaintext: str = ""
+
+@dataclasses.dataclass
+class Pin:
+    owner: str
+    repo: str
+    filename: str
+
+    rev: str
+    version: str
+    hash: str
+    cargo: CargoPin
+    pnpm: str = ""
+    rebar: str = ""
+
+
+    def write(self) -> None:
+        if not self.filename:
+            raise ValueError("No filename set")
+
+        with open(self.filename, "w") as fd:
+            pin = dataclasses.asdict(self)
+            del pin["filename"]
+            del pin["owner"]
+            del pin["repo"]
+            json.dump(pin, fd, indent=2)
+            fd.write("\n")
+
+    def get_fod_hash_from_expr(self, expr):
+        """
+        Builds `expr` and scans the output for the fod hash mismatch,
+        then returns the actual hash.
+
+        Panics if the build succeeds or no correct hash was reported.
+        """
+
+        proc = subprocess.run(["nix-build", "-I", NIXPKGS, "-E", expr], stderr=subprocess.PIPE)
+        if proc.returncode != 1:
+            raise ValueError("Expected nix-build to fail")
+
+        # Iterate list in reverse order so we get the "got:" line early
+        stderr = proc.stderr.decode()
+        for line in stderr.split("\n")[::-1]:
+            cols = line.split()
+            if cols and cols[0] == "got:":
+                print(f"-> {cols[1]}")
+                return cols[1]
+
+        print(stderr)
+        raise ValueError("No fixed output hash found")
+
+    def get_fod_hash_cargo(self, src_root):
+        print(f"Getting fod hash for cargo deps at rev '{self.rev}' and root '{src_root}'")
+
+        expr = f"""
+            with import <nixpkgs> {{}};
+            rustPlatform.fetchCargoVendor rec {{
+                src = fetchFromGitHub {{ 
+                    owner = "{self.owner}"; 
+                    repo = "{self.repo}"; 
+                    rev = "{self.rev}"; 
+                    hash = "{self.hash}"; 
+                }};
+                hash = "";
+                sourceRoot = "${{src.name}}/{src_root}";
+            }}
+        """
+
+        return self.get_fod_hash_from_expr(expr)
+
+    def get_fod_hash_pnpm(self):
+        print(f"Getting fod hash for pnpm deps at rev '{self.rev}'")
+
+        expr = f"""
+            with import <nixpkgs> {{}};
+            fetchPnpmDeps {{
+                pname = "{self.repo}-prefetch";
+                version = "0";
+                src = fetchFromGitHub {{ 
+                    owner = "{self.owner}"; 
+                    repo = "{self.repo}"; 
+                    rev = "{self.rev}"; 
+                    hash = "{self.hash}"; 
+                }};
+                inherit pnpm;
+                fetcherVersion = 4;
+                hash = "";
+            }}
+        """
+
+        return self.get_fod_hash_from_expr(expr)
+
+    def get_fod_hash_rebar(self, path):
+        print(f"Getting fod hash for rebar deps at rev '{self.rev}' and path '{path}'")
+
+        expr = f"""
+            with import <nixpkgs> {{}};
+            (beamPackages.fetchRebar3Deps {{
+                name = "{self.repo}-prefetch";
+                version = "0";
+                src = "${{fetchFromGitHub {{ 
+                    owner = "{self.owner}"; 
+                    repo = "{self.repo}"; 
+                    rev = "{self.rev}"; 
+                    hash = "{self.hash}"; 
+                }}}}/{path}";
+                sha256 = "";
+            }}).overrideAttrs
+                (
+                    final: prev: {{
+                    nativeBuildInputs = (prev.nativeBuildInputs or [ ]) ++ [
+                        git
+                        cacert
+                    ];
+                    postInstall = ''
+                        find $out -name .git -prune -execdir rm -r {{}} +
+                    '';
+                    }}
+                )
+        """
+
+        return self.get_fod_hash_from_expr(expr)
+
+
+
+def github_get(path: str) -> Dict:
+    """Send a GET request to GitHub, optionally adding GITHUB_TOKEN auth header"""
+    url = f"https://api.github.com/{path.lstrip('/')}"
+    print(f"Retrieving {url}")
+
+    req = Request(url)
+
+    if "GITHUB_TOKEN" in os.environ:
+        req.add_header("authorization", f"Bearer {os.environ['GITHUB_TOKEN']}")
+
+    with urlopen(req) as resp:
+        return json.loads(resp.read())
+
+
+def get_latest_release(owner: str, repo: str) -> str:
+    return github_get(f"/repos/{owner}/{repo}/releases/latest")["tag_name"]
+
+
+def prefetch_github(owner: str, repo: str, rev: str) -> str:
+    """Prefetch GitHub rev and return SRI hash"""
+    print(f"Prefetching {owner}/{repo}({rev})")
+
+    proc = subprocess.run(
+        ["nix-prefetch-github", owner, repo, "--rev", rev, "--fetch-submodules"],
+        check=True,
+        stdout=subprocess.PIPE,
+    )
+
+    return json.loads(proc.stdout)["hash"]
+
+
+
+if __name__ == "__main__":
+    parser = argparse.ArgumentParser(
+        prog="update.py",
+        description="Prefetches hashes for a specific fluxer revision"
+    )
+    parser.add_argument("--rev", 
+                        help="revision to prefetch (defaults to latest release)")
+    parser.add_argument("--stdout", 
+                        action="store_true", 
+                        default=False, 
+                        help="write pin info to stdout instead of file")
+
+    results = parser.parse_args()
+    if help in results:
+        parser.print_help()
+        sys.exit(0)
+    
+    if not results.rev:
+        rev = get_latest_release(OWNER, REPO)
+        # Tag style: sub-service@yyyy.mdd.hhmmss
+        [year, monthday, _] = rev.split("@")[1].split(".")
+        month = monthday[:-2]
+        day = monthday[-2:]
+        version = f"0-unstable-{year}-{month:>02}-{day}"
+    else:
+        rev = results.rev
+        version = "change-me"
+
+    hash = prefetch_github(OWNER, REPO, rev)
+    pin = Pin(rev=rev, 
+              hash=hash,
+              version=version, 
+              owner=OWNER, 
+              repo=REPO, 
+              cargo=CargoPin(),
+              filename=os.path.join(SCRIPT_DIR, "pin.json"))
+    
+    pin.cargo.hash = pin.get_fod_hash_cargo("")
+    pin.cargo.libFluxcore = pin.get_fod_hash_cargo("fluxer_app/rust/libfluxcore")
+    pin.cargo.libFluxwebp = pin.get_fod_hash_cargo("fluxer_app/rust/libfluxwebp")
+    pin.cargo.libGuildMemberListNif = pin.get_fod_hash_cargo("fluxer_gateway/native/guild_member_list_oset_nif")
+    pin.cargo.libPushMarkdownPlaintext = pin.get_fod_hash_cargo("fluxer_gateway/native/push_markdown_plaintext_nif")
+
+    pin.pnpm = pin.get_fod_hash_pnpm()
+
+    pin.rebar = pin.get_fod_hash_rebar("fluxer_gateway")
+
+    pin.write()
\ No newline at end of file
