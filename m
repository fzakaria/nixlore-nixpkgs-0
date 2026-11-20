From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsvizor: remove dependency on `pkgsStatic`
Date: Fri, 20 Nov 2026 01:34:47 +0000
Message-ID: <590695.patch.e1bb715993dc@nixpkgs.nixlore.dev>
In-Reply-To: <590695@nixpkgs.nixlore.dev>
References: <590695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590695/commits/e1bb715993dc47cad4a1269aa8260116e121a23e
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/590100
---
 pkgs/by-name/dn/dnsvizor/package.nix | 31 +++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dn/dnsvizor/package.nix b/pkgs/by-name/dn/dnsvizor/package.nix
index 4bc57cf29c2a..1574e8c8beed 100644
--- a/pkgs/by-name/dn/dnsvizor/package.nix
+++ b/pkgs/by-name/dn/dnsvizor/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pkgsStatic,
+  gmp,
   ocamlPackages,
   dune_3,
   solo5,
@@ -113,10 +113,31 @@ stdenv.mkDerivation {
         nativeBuildInputs = prev.nativeBuildInputs ++ [ ocaml-solo5 ];
 
         propagatedBuildInputs = [
-          ((pkgsStatic.gmp.override { cxx = false; }).overrideAttrs {
-            # stack protector canary slot at %fs:0x28 does not exist in solo5 unikernel
-            hardeningDisable = [ "stackprotector" ];
-          })
+          (
+            (gmp.override {
+              withStatic = true;
+              cxx = false;
+            }).overrideAttrs
+              {
+                hardeningDisable = [
+                  # Stops Nix's compiler wrapper from injecting -D_FORTIFY_SOURCE=2,
+                  # which turns standard C calls into glibc-specific __*_chk functions
+                  # (like __fprintf_chk) that do not exist in Solo5's nolibc.
+                  "fortify"
+                  # Solo5 unikernels are built as static,
+                  # non-relocatable executables (-fno-pic / -no-pie),
+                  # and mixing PIC object files into a static Solo5 link
+                  # causes relocation or assembly failures.
+                  "pic"
+                  # Stops Nix's compiler wrapper from injecting -fstack-protector-strong,
+                  # which emits runtime stack-canary checks
+                  # (eg. canary slot at %fs:0x28,
+                  # the address of the current thread's user-space thread structure)
+                  # that Solo5's freestanding environment does not provide.
+                  "stackprotector"
+                ];
+              }
+          )
         ];
 
         preInstall = "mkdir -p $out/lib/ocaml/${ocaml.version}/solo5-sysroot/lib";
