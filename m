From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lutok: 0.4 -> 0.6.3
Date: Sat, 28 Nov 2026 04:13:34 +0000
Message-ID: <594449.patch.80cb5d534b0c@nixpkgs.nixlore.dev>
In-Reply-To: <594449@nixpkgs.nixlore.dev>
References: <594449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594449/commits/80cb5d534b0cbc4ef8e5f9c3f14ce529c55dbe8e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/freebsd/lutok/releases/tag/lutok-0.5
https://github.com/freebsd/lutok/releases/tag/lutok-0.6
https://github.com/freebsd/lutok/releases/tag/lutok-0.6.1
https://github.com/freebsd/lutok/releases/tag/lutok-0.6.2
https://github.com/freebsd/lutok/releases/tag/lutok-0.6.3
---
 pkgs/by-name/lu/lutok/package.nix | 34 ++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/lu/lutok/package.nix b/pkgs/by-name/lu/lutok/package.nix
index d112e086fc47..a2e0bf1d2240 100644
--- a/pkgs/by-name/lu/lutok/package.nix
+++ b/pkgs/by-name/lu/lutok/package.nix
@@ -5,12 +5,13 @@
   atf,
   autoreconfHook,
   kyua,
-  lua5_2_compat,
+  lua5_5,
   pkg-config,
   gitUpdater,
 }:
+
 let
-  lua = lua5_2_compat;
+  lua = lua5_5;
 in
 
 lib.fix (
@@ -28,7 +29,7 @@ lib.fix (
     kyua' =
       (kyua.override {
         lutok = drv.overrideAttrs (_: {
-          doCheck = false;
+          doInstallCheck = false;
         });
       }).overrideAttrs
         (_: {
@@ -39,7 +40,7 @@ lib.fix (
   in
   stdenv.mkDerivation (finalAttrs: {
     pname = "lutok";
-    version = "0.4";
+    version = "0.6.3";
 
     outputs = [
       "out"
@@ -50,7 +51,7 @@ lib.fix (
       owner = "freebsd";
       repo = "lutok";
       rev = "lutok-${finalAttrs.version}";
-      hash = "sha256-awAFxx9q8dZ6JO1/mShjhJnOPTLn1wCT4VrB4rlgWyg=";
+      hash = "sha256-HpTs/BF0F3jFZrh6K5X6z6T9ySK/EsR/KZw1462RDTY=";
     };
 
     strictDeps = true;
@@ -63,17 +64,26 @@ lib.fix (
       pkg-config
     ];
 
+    configureFlags = lib.optionals finalAttrs.finalPackage.doInstallCheck [
+      (lib.enableFeature true "atf")
+    ];
+
     enableParallelBuilding = true;
 
-    makeFlags = [
-      # Lutok isn’t compatible with C++17, which is the default on current clang and GCC.
-      "CXXFLAGS=-std=c++11"
-    ];
+    doInstallCheck = true;
 
-    doCheck = true;
+    installCheckInputs = [ atf' ];
+    nativeInstallCheckInputs = [ kyua' ];
 
-    checkInputs = [ atf' ];
-    nativeCheckInputs = [ kyua' ];
+    # Lutok expects to run the installed tests. Run them as part of check phase then delete them to avoid creating
+    # references to the ATF package used to bootstrap Lutok.
+    installCheckPhase = ''
+      runHook preInstallCheck
+      cd $out/tests/lutok
+      HOME=$TMPDIR PATH+=$out/bin:$PATH PKG_CONFIG_PATH=''${!outputDev}/lib/pkgconfig:$PKG_CONFIG_PATH kyua test
+      rm -rf $out/tests/lutok
+      runHook postInstallCheck
+    '';
 
     passthru.updateScript = gitUpdater { rev-prefix = "lutok-"; };
 
