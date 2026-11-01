From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dnf4: use regular callPackage
Date: Sun, 01 Nov 2026 20:07:59 +0000
Message-ID: <581905.patch.8dfb242c99ed@nixpkgs.nixlore.dev>
In-Reply-To: <581905@nixpkgs.nixlore.dev>
References: <581905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581905/commits/8dfb242c99ed4888640962c1f5725cc880105d45
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnf4/wrapper.nix | 13 +++++--------
 pkgs/top-level/all-packages.nix                  |  2 +-
 2 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/dnf4/wrapper.nix b/pkgs/development/python-modules/dnf4/wrapper.nix
index c8cd1c1c261d..d5c6526e6202 100644
--- a/pkgs/development/python-modules/dnf4/wrapper.nix
+++ b/pkgs/development/python-modules/dnf4/wrapper.nix
@@ -1,16 +1,13 @@
 {
   lib,
-  wrapPython,
-  python,
   stdenv,
-  dnf4,
-  dnf-plugins-core,
-  plugins ? [ dnf-plugins-core ],
+  python3Packages,
+  plugins ? (with python3Packages; [ dnf-plugins-core ]),
 }:
 let
-  pluginPaths = map (p: "${p}/${python.sitePackages}/dnf-plugins") plugins;
+  pluginPaths = map (p: "${p}/${python3Packages.python.sitePackages}/dnf-plugins") plugins;
 
-  dnf4-unwrapped = dnf4;
+  dnf4-unwrapped = python3Packages.dnf4;
 in
 
 stdenv.mkDerivation {
@@ -25,7 +22,7 @@ stdenv.mkDerivation {
 
   dontUnpack = true;
 
-  nativeBuildInputs = [ wrapPython ];
+  nativeBuildInputs = with python3Packages; [ wrapPython ];
 
   propagatedBuildInputs = [ dnf4-unwrapped ] ++ plugins;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aa7bc9199535..100be78b1c59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -343,7 +343,7 @@ with pkgs;
 
   dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
 
-  dnf4 = python3Packages.callPackage ../development/python-modules/dnf4/wrapper.nix { };
+  dnf4 = callPackage ../development/python-modules/dnf4/wrapper.nix { };
 
   inherit (gridlock) nyarr;
 
