From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-fontconfig: fix build, bump
Date: Tue, 23 Dec 2025 17:50:52 +0000
Message-ID: <473632.patch.bb3d08d89dc2@nixpkgs.nixlore.dev>
In-Reply-To: <473632@nixpkgs.nixlore.dev>
References: <473632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473632/commits/bb3d08d89dc27e5d5cd0ef83a2213e3bce9b7a57
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra: https://hydra.nixos.org/build/316500429/nixlog/1

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-fontconfig/default.nix              | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-fontconfig/default.nix b/pkgs/development/python-modules/python-fontconfig/default.nix
index 18f40cbb647c..bbe579e63648 100644
--- a/pkgs/development/python-modules/python-fontconfig/default.nix
+++ b/pkgs/development/python-modules/python-fontconfig/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 
   # build-system
   cython,
@@ -22,13 +22,14 @@ let
 in
 buildPythonPackage rec {
   pname = "python-fontconfig";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "python_fontconfig";
-    inherit version;
-    sha256 = "sha256-qka4KksXW9LPn+Grmyng3kyrhwIEG7UEpVDeKfX89zM=";
+  src = fetchFromGitHub {
+    owner = "lilydjwg";
+    repo = "python-fontconfig";
+    tag = "v${version}";
+    hash = "sha256-4qxl5a9oKmhrF8O2OjA8X1wsHyEHL4ViRt20IcU/ANw=";
   };
 
   build-system = [
@@ -46,7 +47,6 @@ buildPythonPackage rec {
 
   preCheck = ''
     export FONTCONFIG_FILE=${fontsConf};
-    export HOME=$TMPDIR
   '';
 
   checkPhase = ''
@@ -55,10 +55,12 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
+  pythonImportsCheck = [ "fontconfig" ];
+
   meta = {
     homepage = "https://github.com/Vayn/python-fontconfig";
     description = "Python binding for Fontconfig";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
     maintainers = [ ];
   };
