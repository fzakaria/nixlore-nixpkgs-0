From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] buildLinux: inherit build inputs from the kernel
Date: Wed, 07 Oct 2026 01:38:20 +0000
Message-ID: <571141.patch.d5a370e19969@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/d5a370e199695a6819ba5fe98f53f5e730d51ff7
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the discrepancies can cause configuration inconsistency
because of e.g. Kconfig settings having defaults that depend on the
presence of the `openssl(1)` command.
---
 pkgs/os-specific/linux/kernel/generic.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 8d4beab81183..7016c21eba69 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -172,20 +172,7 @@ lib.makeOverridable (
 
       generateConfig = ./generate-config.pl;
 
-      depsBuildBuild = [ buildPackages.stdenv.cc ];
-      nativeBuildInputs = [
-        perl
-        gmp
-        libmpc
-        mpfr
-        bison
-        flex
-      ]
-      ++ lib.optional (lib.versionAtLeast version "5.2") pahole
-      ++ lib.optionals withRust [
-        rust-bindgen-unwrapped
-        rustc-unwrapped
-      ];
+      inherit (kernel) depsBuildBuild nativeBuildInputs;
 
       env = {
         RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
