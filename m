From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] python313Packages.swh-scanner: switch to `finalAttrs` pattern
Date: Mon, 16 Mar 2026 07:08:30 +0000
Message-ID: <500321.patch.62308c324ca9@nixpkgs.nixlore.dev>
In-Reply-To: <500321@nixpkgs.nixlore.dev>
References: <500321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500321/commits/62308c324ca98915eb2d1742b5bd625c54c7a231
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/swh-scanner/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/swh-scanner/default.nix b/pkgs/development/python-modules/swh-scanner/default.nix
index 7dcfb97929e8..479cd4abd9d7 100644
--- a/pkgs/development/python-modules/swh-scanner/default.nix
+++ b/pkgs/development/python-modules/swh-scanner/default.nix
@@ -22,7 +22,7 @@
   types-requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "swh-scanner";
   version = "0.8.3";
   pyproject = true;
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     group = "swh";
     owner = "devel";
     repo = "swh-scanner";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-baUUuYFapBD7iuDaDP8CSR9f4glVZcS5qBpZddVf7z8=";
   };
 
@@ -66,7 +66,7 @@ buildPythonPackage rec {
     types-requests
   ];
 
-  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin) [
+  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
     # Failed: Failed to start the server after 5 seconds.
     "test_add_provenance_with_release"
     "test_add_provenance_with_revision"
@@ -81,10 +81,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://gitlab.softwareheritage.org/swh/devel/swh-scanner/-/tags/${src.tag}";
+    changelog = "https://gitlab.softwareheritage.org/swh/devel/swh-scanner/-/tags/${finalAttrs.src.tag}";
     description = "Source code scanner to analyze code bases and compare them with source code artifacts archived by Software Heritage";
     homepage = "https://gitlab.softwareheritage.org/swh/devel/swh-scanner";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
   };
-}
+})
