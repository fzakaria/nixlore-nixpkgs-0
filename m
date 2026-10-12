From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] chatgpt: count duplicate control fields regardless of spacing
Date: Mon, 12 Oct 2026 23:45:31 +0000
Message-ID: <573416.patch.1ade1ab9445d@nixpkgs.nixlore.dev>
In-Reply-To: <573416@nixpkgs.nixlore.dev>
References: <573416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573416/commits/1ade1ab9445d092cca83d880d3decbb49e37b194
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/test-update.py | 9 +++++++++
 pkgs/by-name/ch/chatgpt/update.sh      | 6 +++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatgpt/test-update.py b/pkgs/by-name/ch/chatgpt/test-update.py
index 66a1bbbc0f67..7f4112edd4de 100644
--- a/pkgs/by-name/ch/chatgpt/test-update.py
+++ b/pkgs/by-name/ch/chatgpt/test-update.py
@@ -179,6 +179,15 @@ if '--print-path' in sys.argv: print(path)
                 )
                 self.run_update(success=False)
 
+    def test_duplicate_fields_with_other_spacing_are_rejected(self):
+        for field in self.metadata["amd64"]:
+            for suffix in ["", "\t", "1.0"]:
+                with self.subTest(field=field, suffix=suffix):
+                    self.index_overrides["amd64"] = (
+                        self.metadata_text("amd64") + f"{field}:{suffix}\n"
+                    )
+                    self.run_update(success=False)
+
     def test_missing_field_is_not_borrowed_from_another_package(self):
         self.metadata["amd64"].pop("SHA256")
         self.index_overrides["amd64"] = (
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index 6d3df5931570..6ad42aa09455 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -41,7 +41,11 @@ get_field() {
 
   local value
   value=$(awk -v field="$field" '
-    index($0, field ": ") == 1 { count++; value = substr($0, length(field) + 3) }
+    index($0, field ":") == 1 {
+      count++
+      value = substr($0, length(field) + 2)
+      sub(/^[ \t]+/, "", value)
+    }
     END {
       if (count != 1 || value == "") exit 1
       print value
