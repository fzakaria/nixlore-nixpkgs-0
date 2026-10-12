From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] chatgpt: keep update fields within a validated package record
Date: Mon, 12 Oct 2026 23:45:29 +0000
Message-ID: <573416.patch.a2378ef59bab@nixpkgs.nixlore.dev>
In-Reply-To: <573416@nixpkgs.nixlore.dev>
References: <573416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573416/commits/a2378ef59babce6b9a65ecb5ed104eb860d0950c
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reject duplicate and ambiguous Debian metadata rather than combining fields across package paragraphs. Repair malformed stored Darwin hash pins and cover these cases with offline fixtures.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ch/chatgpt/test-update.nix |  2 +
 pkgs/by-name/ch/chatgpt/test-update.py  | 55 +++++++++++++++++++++++--
 pkgs/by-name/ch/chatgpt/update.sh       | 31 ++++++++++++--
 3 files changed, 82 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ch/chatgpt/test-update.nix b/pkgs/by-name/ch/chatgpt/test-update.nix
index 418471d5356c..c1a36bff86f1 100644
--- a/pkgs/by-name/ch/chatgpt/test-update.nix
+++ b/pkgs/by-name/ch/chatgpt/test-update.nix
@@ -6,6 +6,7 @@
   dpkg,
   gzip,
   gnused,
+  gawk,
   jq,
   libxml2,
   nix,
@@ -19,6 +20,7 @@ runCommand "chatgpt-updater-test"
       dpkg
       gzip
       gnused
+      gawk
       jq
       libxml2
       nix
diff --git a/pkgs/by-name/ch/chatgpt/test-update.py b/pkgs/by-name/ch/chatgpt/test-update.py
index 346579a66de8..ef8c517e75af 100644
--- a/pkgs/by-name/ch/chatgpt/test-update.py
+++ b/pkgs/by-name/ch/chatgpt/test-update.py
@@ -52,6 +52,7 @@ class UpdateTests(unittest.TestCase):
         self.source.write_text('{"original": true}\n')
         self.mapping = {}
         self.metadata = {}
+        self.index_overrides = {}
         for architecture in ["amd64", "arm64"]:
             self.set_linux_artifact(architecture, debian_archive(architecture))
         darwin = self.root / "darwin.zip"
@@ -109,12 +110,12 @@ if '--print-path' in sys.argv: print(path)
             f'<rss xmlns:sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle"><channel><item><sparkle:shortVersionString>{VERSION}</sparkle:shortVersionString><enclosure url="{darwin_url or self.darwin_url}" length="{size}"/></item></channel></rss>'
         )
         self.mapping[f"{BASE_URL}/appcast.xml"] = str(appcast)
-        for architecture, fields in self.metadata.items():
+        for architecture in self.metadata:
             index = self.root / f"{architecture}.gz"
             index.write_bytes(
                 gzip.compress(
-                    "".join(
-                        f"{key}: {value}\n" for key, value in fields.items()
+                    self.index_overrides.get(
+                        architecture, self.metadata_text(architecture)
                     ).encode()
                 )
             )
@@ -146,6 +147,54 @@ if '--print-path' in sys.argv: print(path)
         self.assertEqual(list(self.root.glob(".chatgpt-source.*")), [])
         return result
 
+    def metadata_text(self, architecture):
+        return "".join(
+            f"{key}: {value}\n" for key, value in self.metadata[architecture].items()
+        )
+
+    def test_unrelated_package_paragraph_is_ignored(self):
+        self.index_overrides["amd64"] = (
+            "Package: unrelated\nArchitecture: amd64\nVersion: 1.0\n\n"
+            + self.metadata_text("amd64")
+        )
+        self.run_update()
+        self.assertEqual(
+            json.loads(self.source.read_text())["x86_64-linux"]["version"], VERSION
+        )
+
+    def test_ambiguous_matching_paragraphs_are_rejected(self):
+        record = self.metadata_text("amd64")
+        self.index_overrides["amd64"] = record + "\n" + record
+        self.run_update(success=False)
+
+    def test_duplicate_metadata_field_is_rejected(self):
+        self.index_overrides["amd64"] = self.metadata_text("amd64") + "Version: 1.0\n"
+        self.run_update(success=False)
+
+    def test_missing_field_is_not_borrowed_from_another_package(self):
+        self.metadata["amd64"].pop("SHA256")
+        self.index_overrides["amd64"] = (
+            self.metadata_text("amd64")
+            + "\nPackage: unrelated\nArchitecture: amd64\n"
+            + "SHA256: "
+            + "0" * 64
+            + "\n"
+        )
+        self.run_update(success=False)
+
+    def test_malformed_darwin_hash_pin_is_refreshed(self):
+        self.run_update()
+        data = json.loads(self.source.read_text())
+        data["aarch64-darwin"]["src"].pop("hash")
+        self.source.write_text(json.dumps(data))
+        (self.root / "prefetch.log").unlink()
+        self.run_update()
+        self.assertEqual(
+            json.loads(self.source.read_text())["aarch64-darwin"]["src"]["hash"],
+            digest((self.root / "darwin.zip").read_bytes()),
+        )
+        self.assertTrue((self.root / "prefetch.log").exists())
+
     def test_valid_update(self):
         self.run_update()
         data = json.loads(self.source.read_text())
diff --git a/pkgs/by-name/ch/chatgpt/update.sh b/pkgs/by-name/ch/chatgpt/update.sh
index 3afff3c7e9ef..410fddfc92fd 100755
--- a/pkgs/by-name/ch/chatgpt/update.sh
+++ b/pkgs/by-name/ch/chatgpt/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gzip jq libxml2 dpkg
+#!nix-shell -i bash -p curl gzip jq libxml2 dpkg gawk
 # shellcheck shell=bash
 
 set -o errexit
@@ -39,7 +39,29 @@ get_field() {
   local field="$1"
   local metadata="$2"
 
-  sed -n "s/^$field: //p" <<< "$metadata" | head -n 1
+  local value
+  value=$(sed -n "s/^$field: //p" <<< "$metadata")
+  [[ -n "$value" && "$value" != *$'\n'* ]] || fail "missing or duplicate $field field"
+  printf '%s\n' "$value"
+}
+
+select_linux_metadata() {
+  # Keep every field within one matching Debian control paragraph.
+  awk -v architecture="$1" '
+    BEGIN { RS = ""; FS = "\n" }
+    {
+      package = arch = ""
+      for (i = 1; i <= NF; i++) {
+        if ($i ~ /^Package: /) package = substr($i, 10)
+        if ($i ~ /^Architecture: /) arch = substr($i, 15)
+      }
+      if (package == "chatgpt" && arch == architecture) {
+        print $0
+        matches++
+      }
+    }
+    END { if (matches != 1) exit 1 }
+  '
 }
 
 fetch_linux_metadata() {
@@ -62,7 +84,8 @@ for pair in \
   "x86_64-linux amd64" \
   "aarch64-linux arm64"; do
   read -r system architecture <<< "$pair"
-  metadata=$(fetch_linux_metadata "$architecture")
+  metadata=$(fetch_linux_metadata "$architecture" | select_linux_metadata "$architecture") \
+    || fail "expected one chatgpt record for $architecture"
 
   [[ $(get_field Package "$metadata") == chatgpt ]]
   [[ $(get_field Architecture "$metadata") == "$architecture" ]]
@@ -101,6 +124,8 @@ if [[ -f "$SOURCE_JSON" ]] && jq -e \
   --arg arm64_hash "$ARM64_EXPECTED_HASH" \
   '.["aarch64-darwin"].version == $darwin_version
     and .["aarch64-darwin"].src.url == $darwin_url
+    and (.["aarch64-darwin"].src.hash | type) == "string"
+    and (.["aarch64-darwin"].src.hash | test("^sha256-[A-Za-z0-9+/]{43}=$"))
     and .["x86_64-linux"].version == $amd64_version
     and .["x86_64-linux"].src.url == $amd64_url
     and .["aarch64-linux"].version == $arm64_version
