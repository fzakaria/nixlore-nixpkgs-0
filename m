From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umockdev: fix musl build
Date: Sat, 06 Jun 2026 15:19:14 +0000
Message-ID: <528848.patch.c8b54a3b4c66@nixpkgs.nixlore.dev>
In-Reply-To: <528848@nixpkgs.nixlore.dev>
References: <528848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528848/commits/c8b54a3b4c668a3039b299b7895ab8b3e2e43233
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes:
- pkgsMusl.umockdev
- pkgsCross.musl64.umockdev
---
 pkgs/by-name/um/umockdev/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
index 96484e269461..c7a1357dbddc 100644
--- a/pkgs/by-name/um/umockdev/package.nix
+++ b/pkgs/by-name/um/umockdev/package.nix
@@ -84,12 +84,17 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dgtk_doc=true"
   ];
 
-  doCheck = true;
+  # glibc valgrind can't measure musl binaries (and vice versa)
+  doCheck = stdenv.hostPlatform.libc == stdenv.buildPlatform.libc;
 
   postPatch = ''
     # Substitute the path to this derivation in the patch we apply.
     substituteInPlace src/umockdev-wrapper \
       --subst-var-by 'LIBDIR' "''${!outputLib}/lib"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isMusl ''
+    substituteInPlace src/libumockdev-preload.c \
+      --replace-fail libc.so.6 libc.so
   '';
 
   preCheck = ''
