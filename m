From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.docling-parse: 7.8.1 -> 7.24.2
Date: Tue, 27 Oct 2026 01:06:30 +0000
Message-ID: <579475.patch.79a8cbd27761@nixpkgs.nixlore.dev>
In-Reply-To: <579475@nixpkgs.nixlore.dev>
References: <579475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579475/commits/79a8cbd27761e37557c703554b8307d1f6105342
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/docling-parse/default.nix  | 50 ++++++++++++-------
 1 file changed, 32 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
index 549b155ff045..5b10e78bf712 100644
--- a/pkgs/development/python-modules/docling-parse/default.nix
+++ b/pkgs/development/python-modules/docling-parse/default.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-parse";
-  version = "7.8.1";
+  version = "7.24.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -40,23 +40,37 @@ buildPythonPackage (finalAttrs: {
     owner = "docling-project";
     repo = "docling-parse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WTXWIJWwxfBdPnoCvo1sq7o9itG/MUX3FNz1GGtvaVo=";
+    hash = "sha256-wuPK41aFj285MEKeEoH64vjocv8baILXucx0ugb0EHA=";
   };
 
-  # cibuildwheel and delocate are listed as build-system dependencies but are only used in CI to
-  # build wheels.
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail \
-        "cmake>=3.27.0,<4.0.0" \
-        "cmake>=3.27.0" \
-      --replace-fail \
-        "\"cibuildwheel>=2.19.2,<4.0.0; python_version >= '3.11'\"," \
-        "" \
-      --replace-fail \
-        '"delocate>=0.11.0,<1.0.0",' \
-        ""
-  '';
+  postPatch =
+    # cibuildwheel and delocate are listed as build-system dependencies but are only used in CI to
+    # build wheels.
+    ''
+      substituteInPlace pyproject.toml \
+        --replace-fail \
+          "\"cibuildwheel>=4.3.0,<5.0.0; python_version >= '3.11'\"," \
+          "" \
+        --replace-fail \
+          '"delocate>=0.11.0,<1.0.0",' \
+          ""
+    ''
+    # Upstream vendors utfcpp 4.0.6. In newer releases (as packaged in nixpkgs), the 3-argument
+    # `internal::validate_next` was renamed `internal::decode_next`.
+    + ''
+      substituteInPlace src/parse/pdf_resources/page_font.h \
+        --replace-fail \
+          "utf8::internal::validate_next(itr, value.end(), cp)" \
+          "utf8::internal::decode_next(itr, value.end(), cp)"
+    ''
+    # The throwing `is_directory` overload aborts parsing when a font directory can't be read,
+    # e.g. /System/Library/Fonts in the darwin sandbox
+    + ''
+      substituteInPlace src/render/blend2d_font_resolver.h \
+        --replace-fail \
+          "if (not fs::is_directory(dir))" \
+          "if (std::error_code dir_ec; not fs::is_directory(dir, dir_ec))"
+    '';
 
   dontUseCmakeConfigure = true;
 
@@ -102,9 +116,9 @@ buildPythonPackage (finalAttrs: {
   doCheck = false;
 
   meta = {
-    changelog = "https://github.com/DS4SD/docling-parse/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/docling-project/docling-parse/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Simple package to extract text with coordinates from programmatic PDFs";
-    homepage = "https://github.com/DS4SD/docling-parse";
+    homepage = "https://github.com/docling-project/docling-parse";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
