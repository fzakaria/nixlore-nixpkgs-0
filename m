From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ly: cleanup
Date: Sun, 25 Jan 2026 21:40:19 +0000
Message-ID: <483770.patch.640a1d523e6d@nixpkgs.nixlore.dev>
In-Reply-To: <483770@nixpkgs.nixlore.dev>
References: <483770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483770/commits/640a1d523e6d0db3797e76e72ba5a3e8dd784f9f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/ly/package.nix | 34 ++++++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index ba447952895b..76f57db43fc7 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -1,16 +1,20 @@
 {
-  stdenv,
-  lib,
+  callPackage,
   fetchFromGitea,
-  linux-pam,
+  lib,
   libxcb,
+  linux-pam,
   makeBinaryWrapper,
-  zig_0_15,
-  callPackage,
   nixosTests,
+  stdenv,
+  versionCheckHook,
   x11Support ? true,
+  zig_0_15,
 }:
 
+let
+  zig = zig_0_15;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ly";
   version = "1.3.1";
@@ -25,8 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     makeBinaryWrapper
-    zig_0_15
+    zig
   ];
+
   buildInputs = [
     linux-pam
   ]
@@ -35,22 +40,31 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     ln -s ${
       callPackage ./deps.nix {
-        zig = zig_0_15;
+        inherit zig;
       }
     } $ZIG_GLOBAL_CACHE_DIR/p
   '';
+
   zigBuildFlags = [
     "-Denable_x11_support=${lib.boolToString x11Support}"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.tests = { inherit (nixosTests) ly; };
 
   meta = {
     description = "TUI display manager";
-    license = lib.licenses.wtfpl;
+    longDescription = ''
+      Ly is a lightweight TUI (ncurses-like) display manager for Linux
+      and BSD, designed with portability in mind (e.g. it does not
+      require systemd to run).
+    '';
     homepage = "https://codeberg.org/fairyglade/ly";
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
+    license = lib.licenses.wtfpl;
     mainProgram = "ly";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
   };
 })
