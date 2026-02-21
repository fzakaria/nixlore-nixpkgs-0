From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.shellingham: cleanup
Date: Sat, 21 Feb 2026 20:29:32 +0000
Message-ID: <492860.patch.4ff3ab7d0ff2@nixpkgs.nixlore.dev>
In-Reply-To: <492860@nixpkgs.nixlore.dev>
References: <492860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492860/commits/4ff3ab7d0ff2a96b78b2a423f61c693cf874ebfe
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/shellingham/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/shellingham/default.nix b/pkgs/development/python-modules/shellingham/default.nix
index 3b1694e7d02f..76bb8c18b3d3 100644
--- a/pkgs/development/python-modules/shellingham/default.nix
+++ b/pkgs/development/python-modules/shellingham/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "shellingham";
   version = "1.5.4";
   pyproject = true;
@@ -15,11 +15,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sarugaku";
     repo = "shellingham";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-xeBo3Ok+XPrHN4nQd7M8/11leSV/8z1f7Sj33+HFVtQ=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     pytest-mock
@@ -31,8 +31,8 @@ buildPythonPackage rec {
   meta = {
     description = "Tool to detect the surrounding shell";
     homepage = "https://github.com/sarugaku/shellingham";
-    changelog = "https://github.com/sarugaku/shellingham/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/sarugaku/shellingham/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ mbode ];
   };
-}
+})
