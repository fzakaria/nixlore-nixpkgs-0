From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.echo: use pyproject, unbreak
Date: Wed, 03 Sep 2025 20:14:39 +0000
Message-ID: <439962.patch.19c489c7f728@nixpkgs.nixlore.dev>
In-Reply-To: <439962@nixpkgs.nixlore.dev>
References: <439962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439962/commits/19c489c7f728da08e3116b44850f446b4716c727
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/echo/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/echo/default.nix b/pkgs/development/python-modules/echo/default.nix
index ca2d32af37a7..9c9dc5549d78 100644
--- a/pkgs/development/python-modules/echo/default.nix
+++ b/pkgs/development/python-modules/echo/default.nix
@@ -17,9 +17,9 @@
 buildPythonPackage rec {
   pname = "echo";
   version = "0.11.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "glue-viz";
@@ -28,15 +28,18 @@ buildPythonPackage rec {
     sha256 = "sha256-Uikzn9vbLctiZ6W0uA6hNvr7IB/FhCcHk+JxBW7yrA4=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
+  ];
+
+  nativeBuildInputs = [
     qt6.wrapQtAppsHook
   ];
 
   buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     qt6.qtconnectivity
     qt6.qtbase
     qt6.qttools
