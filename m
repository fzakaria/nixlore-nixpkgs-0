From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pymitsubishi: migrate to finalAttrs
Date: Sun, 07 Jun 2026 21:57:38 +0000
Message-ID: <529272.patch.446528d94632@nixpkgs.nixlore.dev>
In-Reply-To: <529272@nixpkgs.nixlore.dev>
References: <529272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529272/commits/446528d946321b5e2a85bc5c3c5a2787e5820c85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymitsubishi/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pymitsubishi/default.nix b/pkgs/development/python-modules/pymitsubishi/default.nix
index 0ef9e9511cc5..66af76967451 100644
--- a/pkgs/development/python-modules/pymitsubishi/default.nix
+++ b/pkgs/development/python-modules/pymitsubishi/default.nix
@@ -9,7 +9,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pymitsubishi";
   version = "0.5.2";
   pyproject = true;
@@ -17,13 +17,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pymitsubishi";
     repo = "pymitsubishi";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-e2BbeJQH1SSge/SoU5ylF1/wHz2BBcBRqlpvX8WFJhs=";
   };
 
   postPatch = ''
     # make sure pyproject.toml specifies the correct version
-    grep -qF 'version = "${version}"' pyproject.toml
+    grep -qF 'version = "${finalAttrs.version}"' pyproject.toml
   '';
 
   build-system = [ setuptools ];
@@ -43,8 +43,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library for controlling and monitoring Mitsubishi MAC-577IF-2E air conditioners";
     homepage = "https://github.com/pymitsubishi/pymitsubishi";
-    changelog = "https://github.com/pymitsubishi/pymitsubishi/releases/tag/${src.tag}";
+    changelog = "https://github.com/pymitsubishi/pymitsubishi/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ uvnikita ];
   };
-}
+})
