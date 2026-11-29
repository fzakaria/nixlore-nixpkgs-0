From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyhthon3Packages.glocaltokens: 0.7.6 -> 2.0.0
Date: Sun, 29 Nov 2026 07:37:37 +0000
Message-ID: <594930.patch.7f335fcf55a2@nixpkgs.nixlore.dev>
In-Reply-To: <594930@nixpkgs.nixlore.dev>
References: <594930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594930/commits/7f335fcf55a29febb7a8a4ca666a8aa80dc8fa7b
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/glocaltokens/default.nix   | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/glocaltokens/default.nix b/pkgs/development/python-modules/glocaltokens/default.nix
index 118ef46fe4d7..8b557d0be48d 100644
--- a/pkgs/development/python-modules/glocaltokens/default.nix
+++ b/pkgs/development/python-modules/glocaltokens/default.nix
@@ -8,28 +8,29 @@
   hatch-vcs,
 
   # dependencies
+  aiohttp,
   ghome-foyer-api,
   gpsoauth,
   grpcio,
   requests,
-  simplejson,
   zeroconf,
 
   # test dependencies
   pytestCheckHook,
   faker,
+  trustme,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "glocaltokens";
-  version = "0.7.6";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "leikoilja";
     repo = "glocaltokens";
-    tag = "v${version}";
-    hash = "sha256-+7HpyZUumu1r/UXM4awckjTkpVbCz7MsAJOp2JiJzho=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u8ebqiafuf+4xq4GyMpvcH6yAEE8Ui/gmgrQ6TzpEd0=";
   };
 
   build-system = [
@@ -37,33 +38,35 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
-  dependencies = [
+  propagatedBuildInputs = [
+    aiohttp
     ghome-foyer-api
     gpsoauth
     grpcio
     requests
-    simplejson
     zeroconf
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
     faker
+    trustme
   ];
 
   pythonImportsCheck = [
     "glocaltokens"
     "glocaltokens.client"
+    "glocaltokens.exceptions"
     "glocaltokens.scanner"
   ];
 
   meta = {
     description = "Library to extract google home devices local authentication tokens from google servers";
     homepage = "https://github.com/leikoilja/glocaltokens";
-    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/${src.tag}";
+    changelog = "https://github.com/leikoilja/glocaltokens/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       hensoko
     ];
   };
-}
+})
