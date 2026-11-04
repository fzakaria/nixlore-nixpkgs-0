From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] julia: keep precompile cache out of autoSignDarwinBinariesHook
Date: Wed, 04 Nov 2026 08:54:18 +0000
Message-ID: <583108.patch.57c241ea03ff@nixpkgs.nixlore.dev>
In-Reply-To: <583108@nixpkgs.nixlore.dev>
References: <583108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583108/commits/57c241ea03ff28f369e29561484cae3c93d8078d
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Opus 5.5
---
 pkgs/development/compilers/julia/generic.nix | 25 +++++++++++++++-----
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 38de79e52f49..e4787717557a 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -144,12 +144,25 @@ stdenv.mkDerivation rec {
     ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/julia/cert.pem
   '';
 
-  # remove forbidden reference to $TMPDIR
-  preFixup = lib.optionalString stdenv.hostPlatform.isElf ''
-    for file in libcurl.so libgmpxx.so libmpfr.so; do
-      patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
-    done
-  '';
+  preFixup =
+    # remove forbidden reference to $TMPDIR
+    lib.optionalString stdenv.hostPlatform.isElf ''
+      for file in libcurl.so libgmpxx.so libmpfr.so; do
+        patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # autoSignDarwinBinariesHook re-signs every Mach-O in $out, which rewrites the
+      # pkgimages and invalidates the CRC Julia stored for them in the matching .ji.
+      # Move them out of its reach; the linker already ad-hoc signed them.
+      if [ -d "$out/share/julia/compiled" ]; then
+        mv "$out/share/julia/compiled" "$NIX_BUILD_TOP/julia-pkgimages"
+        restoreJuliaPkgimages() {
+          mv "$NIX_BUILD_TOP/julia-pkgimages" "$out/share/julia/compiled"
+        }
+        postFixupHooks+=(restoreJuliaPkgimages)
+      fi
+    '';
 
   # Code signing is done as part of the build process, but that
   # doesn't quite work so we re-sign it here.
