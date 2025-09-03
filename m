From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.echo: enable tests
Date: Wed, 03 Sep 2025 20:14:40 +0000
Message-ID: <439962.patch.795a54c58eaf@nixpkgs.nixlore.dev>
In-Reply-To: <439962@nixpkgs.nixlore.dev>
References: <439962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439962/commits/795a54c58eaff565d3f700ee4ede0bdd84aa9c3d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/echo/default.nix | 11 ++++++++---
 pkgs/top-level/python-packages.nix               |  4 +++-
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/echo/default.nix b/pkgs/development/python-modules/echo/default.nix
index 9c9dc5549d78..eed34a6e10fe 100644
--- a/pkgs/development/python-modules/echo/default.nix
+++ b/pkgs/development/python-modules/echo/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
@@ -10,6 +11,7 @@
   qt6,
   qtpy,
   pyqt6,
+  mesa,
   pytestCheckHook,
   pytest-cov-stub,
 }:
@@ -48,11 +50,14 @@ buildPythonPackage rec {
     qtpy
   ];
 
-  # collecting ... qt.qpa.xcb: could not connect to display
-  # qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
-  doCheck = false;
+  doCheck = lib.meta.availableOn stdenv.hostPlatform mesa.llvmpipeHook;
+
+  preCheck = ''
+    export QT_QPA_PLATFORM=offscreen
+  '';
 
   nativeCheckInputs = [
+    mesa.llvmpipeHook
     pytestCheckHook
     pytest-cov-stub
   ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 989f26ad914b..4d9d1c81d059 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4561,7 +4561,9 @@ self: super: with self; {
 
   ecdsa = callPackage ../development/python-modules/ecdsa { };
 
-  echo = callPackage ../development/python-modules/echo { };
+  echo = callPackage ../development/python-modules/echo {
+    inherit (pkgs) mesa;
+  };
 
   ecoaliface = callPackage ../development/python-modules/ecoaliface { };
 
