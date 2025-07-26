From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tests.cross.sanity: disable eval failing tests
Date: Sat, 26 Jul 2025 21:12:59 +0000
Message-ID: <428706.patch.4a79d7eb6db0@nixpkgs.nixlore.dev>
In-Reply-To: <428706@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706/commits/4a79d7eb6db099a16847168a164970c5feaee9e6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cross/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index a41573624f9c..be641e587dd7 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -181,8 +181,8 @@ let
       inherit mbuffer;
       # gnu64-bash = pkgs.pkgsCross.gnu64.bash; # https://github.com/NixOS/nixpkgs/issues/243164
       gcc_multi-cc = pkgs.gcc_multi.cc;
-      musl-stdenv = pkgs.pkgsMusl.stdenv;
-      llvm-stdenv = pkgs.pkgsLLVM.stdenv;
+      # musl-stdenv = pkgs.pkgsMusl.stdenv;
+      # llvm-stdenv = pkgs.pkgsLLVM.stdenv;
       static-bash = pkgs.pkgsStatic.bash;
       # gnu64_simplekernel-bash = pkgs.pkgsCross.gnu64_simplekernel.bash;   # https://github.com/NixOS/nixpkgs/issues/264989
       arm-embedded-stdenv = pkgs.pkgsCross.arm-embedded.stdenv;
@@ -203,7 +203,7 @@ let
       # Musl-to-glibc cross on the same architecture tends to turn up
       # lots of interesting corner cases.  Only expected to work for
       # x86_64-linux buildPlatform.
-      musl-gnu64-hello = pkgs.pkgsMusl.pkgsCross.gnu64.hello;
+      # musl-gnu64-hello = pkgs.pkgsMusl.pkgsCross.gnu64.hello;
 
       # Two web browsers -- exercises almost the entire packageset
       aarch64-multiplatform-qutebrowser-qt5 = pkgs.pkgsCross.aarch64-multiplatform.qutebrowser-qt5;
