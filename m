From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] chatgpt: reject empty duplicate metadata fields
Date: Mon, 12 Oct 2026 23:45:30 +0000
Message-ID: <573416.patch.029a5c085f67@nixpkgs.nixlore.dev>
In-Reply-To: <573416@nixpkgs.nixlore.dev>
References: <573416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573416/commits/029a5c085f67c2bafc0b6e4632be7ba2ebece797
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/test-update.py | 8 ++++++++
 pkgs/by-name/ch/chatgpt/update.sh      | 9 +++++++--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/test-update.py b/pkgs/by-name/ch/chatgpt/test-update.py
index ef8c517e75af..66a1bbbc0f67 100644
--- a/pkgs/by-name/ch/chatgpt/test-update.py
+++ b/pkgs/by-name/ch/chatgpt/test-update.py
@@ -171,6 +171,14 @@ if '--print-path' in sys.argv: print(path)
         self.index_overrides["amd64"] = self.metadata_text("amd64") + "Version: 1.0\n"
         self.run_update(success=False)
 
+    def test_empty_duplicate_metadata_field_is_rejected(self):
+        for field in self.metadata["amd64"]:
+            with self.subTest(field=field):
+                self.index_overrides["amd64"] = (
+                    self.metadata_text("amd64") + f"{field}: \n"
+                )
+                self.run_update(success=False)
+
     def test_missing_field_is_not_borrowed_from_another_package(self):
         self.metadata["amd64"].pop("SHA256")
         self.index_overrides["amd64"] = (
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index 410fddfc92fd..6d3df5931570 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -40,8 +40,13 @@ get_field() {
   local metadata="$2"
 
   local value
-  value=$(sed -n "s/^$field: //p" <<< "$metadata")
-  [[ -n "$value" && "$value" != *$'\n'* ]] || fail "missing or duplicate $field field"
+  value=$(awk -v field="$field" '
+    index($0, field ": ") == 1 { count++; value = substr($0, length(field) + 3) }
+    END {
+      if (count != 1 || value == "") exit 1
+      print value
+    }
+  ' <<< "$metadata") || fail "missing or duplicate $field field"
   printf '%s\n' "$value"
 }
 
