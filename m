From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moyopy: 0.7.4 -> 0.7.7
Date: Fri, 13 Feb 2026 05:36:15 +0000
Message-ID: <490010.patch.cfcf191a0520@nixpkgs.nixlore.dev>
In-Reply-To: <490010@nixpkgs.nixlore.dev>
References: <490010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490010/commits/cfcf191a0520ea94fc2c715df08c43eab7d6675a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/moyopy/default.nix          | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/moyopy/default.nix b/pkgs/development/python-modules/moyopy/default.nix
index 6d6a2f2eaad9..4512eba4afbe 100644
--- a/pkgs/development/python-modules/moyopy/default.nix
+++ b/pkgs/development/python-modules/moyopy/default.nix
@@ -14,19 +14,19 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "moyopy";
-  version = "0.7.4";
+  version = "0.7.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spglib";
     repo = "moyo";
-    tag = "v${version}";
-    hash = "sha256-3NL2++a2OxasgoEZbyo9/bfKDxH7e1J/kaKiwvygAZY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+esZ6LiPJG1Oof+6e3i6wZCLEYPdKfTbgXXucJW01sc=";
   };
 
-  sourceRoot = "${src.name}/moyopy";
+  sourceRoot = "${finalAttrs.src.name}/moyopy";
   cargoRoot = "..";
 
   nativeBuildInputs = with rustPlatform; [
@@ -39,14 +39,14 @@ buildPythonPackage rec {
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit
+    inherit (finalAttrs)
       pname
       version
       src
       sourceRoot
       cargoRoot
       ;
-    hash = "sha256-nNKc+U3T6Iv8UqrkKlgCsehBGzjCjvEhTJMLRge27h4=";
+    hash = "sha256-xVSAEEbqZ5Z7CnLECyFw1OMPmjiHtdnzoI65sESd8D8=";
   };
 
   build-system = [
@@ -73,8 +73,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python interface of moyo, a fast and robust crystal symmetry finder";
     homepage = "https://spglib.github.io/moyo/python/";
-    changelog = "https://github.com/spglib/moyo/releases/tag/v${version}";
+    changelog = "https://github.com/spglib/moyo/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
