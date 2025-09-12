From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/55] x11basic: 1.27 -> 1.28-65
Date: Fri, 12 Sep 2025 07:46:47 +0000
Message-ID: <442290.patch.1c2b1a2bf5b9@nixpkgs.nixlore.dev>
In-Reply-To: <442290@nixpkgs.nixlore.dev>
References: <442290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442290/commits/1c2b1a2bf5b99e2ecd811d017dbb0f4e636af0e5
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x1/x11basic/package.nix | 37 +++++++++++++++++-----------
 pkgs/top-level/all-packages.nix      |  4 ---
 2 files changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/x1/x11basic/package.nix b/pkgs/by-name/x1/x11basic/package.nix
index 391d384df6bf..a0756b46a437 100644
--- a/pkgs/by-name/x1/x11basic/package.nix
+++ b/pkgs/by-name/x1/x11basic/package.nix
@@ -1,9 +1,9 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  automake,
-  autoconf,
+  fetchFromGitea,
+  autoreconfHook,
+  fig2dev,
   readline,
   libX11,
   bluez,
@@ -11,19 +11,28 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "X11basic";
-  version = "1.27";
-
-  src = fetchFromGitHub {
-    owner = "kollokollo";
-    repo = "X11basic";
-    rev = finalAttrs.version;
-    sha256 = "1hpxzdqnjl1fiwgs2vrjg4kxm29c7pqwk3g1m4p5pm4x33a3d1q2";
+  pname = "x11basic";
+  version = "1.28-65";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "kollo";
+    repo = "X11Basic";
+    tag = finalAttrs.version;
+    hash = "sha256-07sRUFKJ4CYMtQhRu18PElvNQN2DyKkRJUt7oIhenkA=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  postPatch = ''
+    chmod -R u+w examples/compiler
+    substituteInPlace configure.in \
+      --replace-fail "main(foo)" "int main(int foo)"
+  '';
+
   nativeBuildInputs = [
-    autoconf
-    automake
+    autoreconfHook
+    fig2dev
   ];
 
   buildInputs = [
@@ -33,8 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     bluez
   ];
 
-  preConfigure = "cd src;autoconf";
-
   configureFlags = [
     "--with-bluetooth"
     "--with-usb"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7819e2e87554..71f5affd6a80 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13435,10 +13435,6 @@ with pkgs;
 
   wsjtx = qt5.callPackage ../applications/radio/wsjtx { };
 
-  x11basic = callPackage ../by-name/x1/x11basic/package.nix {
-    autoconf = buildPackages.autoconf269;
-  };
-
   x2goclient = callPackage ../applications/networking/remote/x2goclient { };
 
   x2gokdriveclient = libsForQt5.callPackage ../applications/networking/remote/x2gokdriveclient { };
