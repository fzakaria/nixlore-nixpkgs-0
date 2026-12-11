From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdp-tools: drop emacs-nox
Date: Fri, 11 Dec 2026 07:32:41 +0000
Message-ID: <600651.patch.ee43f9801b45@nixpkgs.nixlore.dev>
In-Reply-To: <600651@nixpkgs.nixlore.dev>
References: <600651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600651/commits/ee43f9801b452af80b0583f235b30241d873cacd
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the name, emacs-nox has huge build-time closure
(e.g. including WebP support) so I'll gladly get rid of that.
As a result, we still get the man pages.  They don't get recompiled,
which only results into tiny differences in formatting at a glance.
---
 pkgs/by-name/xd/xdp-tools/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/xd/xdp-tools/package.nix b/pkgs/by-name/xd/xdp-tools/package.nix
index 2f5039187884..ed46ae4228ce 100644
--- a/pkgs/by-name/xd/xdp-tools/package.nix
+++ b/pkgs/by-name/xd/xdp-tools/package.nix
@@ -47,9 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  depsBuildBuild = [
-    emacs-nox # to generate man pages from .org
-  ];
   nativeBuildInputs = [
     bpftools
     llvmPackages.llvm
@@ -75,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     PRODUCTION = 1;
     DYNAMIC_LIBXDP = 1;
     FORCE_SYSTEM_LIBBPF = 1;
-    FORCE_EMACS = 1;
   };
 
   makeFlags = [
