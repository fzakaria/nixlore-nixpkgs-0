From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dmrconfig: cleanup
Date: Fri, 02 Oct 2026 19:16:07 +0000
Message-ID: <569548.patch.ff0d84841f98@nixpkgs.nixlore.dev>
In-Reply-To: <569548@nixpkgs.nixlore.dev>
References: <569548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569548/commits/ff0d84841f9895887e3b0b98748f9b1f1692fbbb
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmrconfig/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dm/dmrconfig/package.nix b/pkgs/by-name/dm/dmrconfig/package.nix
index ee68d343b9b1..149f790f4434 100644
--- a/pkgs/by-name/dm/dmrconfig/package.nix
+++ b/pkgs/by-name/dm/dmrconfig/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   libusb1,
   systemd,
+  udevCheckHook,
 }:
 
 gcc15Stdenv.mkDerivation (finalAttrs: {
@@ -14,8 +15,8 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "OpenRTX";
     repo = "dmrconfig";
-    rev = finalAttrs.version;
-    sha256 = "1qwix75z749628w583fwp7m7kxbj0k3g159sxb7vgqxbadqqz1ab";
+    tag = finalAttrs.version;
+    hash = "sha256-S4WPcVOr47fP6jqV8MYEcvV56rncDVQ4EiaR88vpkeM=";
   };
 
   patches = [
@@ -23,7 +24,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     (fetchpatch {
       name = "fno-common.patch";
       url = "https://github.com/OpenRTX/dmrconfig/commit/1a6901488db26262a6b69f80b0e795864e9e8d0a.patch";
-      sha256 = "03px1y95a8aspd251i1jj8ggqfjvkqby4lhn5pb7l5c1lzh6h762";
+      hash = "sha256-whxo4KeBFXrWLRZS4heeWzr8HpIyxFBEu1ohVZIP/Q4=";
     })
   ];
 
@@ -33,6 +34,8 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
   ];
 
   doInstallCheck = true;
+  nativeInstallCheckInputs = [ udevCheckHook ];
+
   preConfigure = ''
     substituteInPlace Makefile \
       --replace /usr/local/bin/dmrconfig $out/bin/dmrconfig
@@ -44,9 +47,13 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/lib/udev/rules.d
     make install
     install 99-dmr.rules $out/lib/udev/rules.d/99-dmr.rules
+
+    runHook postInstall
   '';
 
   meta = {
