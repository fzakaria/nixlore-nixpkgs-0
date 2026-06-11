From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] slurm-spank-x11: run pre/post hooks for install and build phase
Date: Thu, 11 Jun 2026 14:52:37 +0000
Message-ID: <530759.patch.5683ebbb6c8a@nixpkgs.nixlore.dev>
In-Reply-To: <530759@nixpkgs.nixlore.dev>
References: <530759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530759/commits/5683ebbb6c8a5ad89fc97d0c7c24da1572c67eed
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slurm-spank-x11/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sl/slurm-spank-x11/package.nix b/pkgs/by-name/sl/slurm-spank-x11/package.nix
index 5a5d694c9b3e..a0a2cbe3102d 100644
--- a/pkgs/by-name/sl/slurm-spank-x11/package.nix
+++ b/pkgs/by-name/sl/slurm-spank-x11/package.nix
@@ -24,16 +24,24 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
 
   buildPhase = ''
+    runHook preBuild
+
     gcc -DX11_LIBEXEC_PROG="\"$out/bin/slurm-spank-x11\"" \
         -g -o slurm-spank-x11 slurm-spank-x11.c
     gcc -I${lib.getDev slurm}/include -DX11_LIBEXEC_PROG="\"$out/bin/slurm-spank-x11\"" -shared -fPIC \
         -g -o x11.so slurm-spank-x11-plug.c
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/lib
     install -m 755 slurm-spank-x11 $out/bin
     install -m 755 x11.so $out/lib
+
+    runHook postInstall
   '';
 
   meta = {
