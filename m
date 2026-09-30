From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/grist: test file import
Date: Wed, 30 Sep 2026 01:04:40 +0000
Message-ID: <568446.patch.4eab0d6ef94e@nixpkgs.nixlore.dev>
In-Reply-To: <568446@nixpkgs.nixlore.dev>
References: <568446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568446/commits/4eab0d6ef94e1d8dadd0ef7fe5e02c0b80b9eebc
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Covers both import failures from #568407: the missing plugins/ directory
and the unreadable upload inside the rootless gVisor sandbox.

Fixes #568407.
---
 nixos/tests/grist.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/tests/grist.nix b/nixos/tests/grist.nix
index 83d2718f4972..b6fdf5ec0100 100644
--- a/nixos/tests/grist.nix
+++ b/nixos/tests/grist.nix
@@ -103,5 +103,19 @@ in
       record = check_answer(r)["records"][0]
       if record["fields"]["result"] != record["fields"]["number"] * 2:
         sys.exit(1)
+
+    # Importing a file needs the built-in parsers registered in plugins/ and a
+    # gVisor sandbox that can read the upload.
+    with subtest("Import a CSV file"):
+      r = requests.post(
+        f"{url}docs",
+        files={"upload": ("import.csv", "name,value\nfoo,1\nbar,2\n")},
+        headers={"X-Requested-With": "XMLHttpRequest"},
+      )
+      import_doc_id = check_answer(r)
+      r = requests.get(f"{url}docs/{import_doc_id}/tables/Import/records")
+      names = [rec["fields"]["name"] for rec in check_answer(r)["records"]]
+      if names != ["foo", "bar"]:
+        sys.exit(1)
   '';
 }
