From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gptfdisk: use installShellFiles
Date: Sun, 08 Feb 2026 15:26:04 +0000
Message-ID: <488366.patch.3bddec61bc4d@nixpkgs.nixlore.dev>
In-Reply-To: <488366@nixpkgs.nixlore.dev>
References: <488366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488366/commits/3bddec61bc4ddc67f13ed21bed4e3a1d0a01bfce
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gptfdisk/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gp/gptfdisk/package.nix b/pkgs/by-name/gp/gptfdisk/package.nix
index 84dc03d3003d..f4beddbe10a5 100644
--- a/pkgs/by-name/gp/gptfdisk/package.nix
+++ b/pkgs/by-name/gp/gptfdisk/package.nix
@@ -7,6 +7,7 @@
   icu,
   ncurses,
   nixosTests,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,6 +21,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-Kr7WG8bSuexJiXPARAuLgEt6ctcUQGm1qSCbKtaTooI=";
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   postPatch = ''
     patchShebangs gdisk_test.sh
   ''
@@ -47,12 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-    mkdir -p $out/sbin
-    mkdir -p $out/share/man/man8
     for prog in gdisk sgdisk fixparts cgdisk
     do
-        install -v -m755 $prog $out/sbin
-        install -v -m644 $prog.8 $out/share/man/man8
+        installBin $prog
+        installManPage $prog.8
     done
   '';
 
