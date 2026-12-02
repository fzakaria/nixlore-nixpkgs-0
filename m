From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.BC: expand incompatible-pointer-types allow to all compilers
Date: Wed, 02 Dec 2026 23:49:26 +0000
Message-ID: <596858.patch.7a41f803a63d@nixpkgs.nixlore.dev>
In-Reply-To: <596858@nixpkgs.nixlore.dev>
References: <596858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596858/commits/7a41f803a63db59619b33a004225d5f33297e986
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this warning is now triggering with clang 23, which will become the
default soon™. this is needed to fix the build on darwin.

we went looking around upstream and other distros for patches, but were
unable to find very much. hopefully allowing this is fine. it's been
fine on linux for a while, at least.
---
 pkgs/top-level/perl-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2d6f9753fc33..26cd32b235c1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -2374,9 +2374,7 @@ with self;
       IPCRun
       Opcodes
     ];
-    env = lib.optionalAttrs stdenv.cc.isGNU {
-      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
-    };
+    env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
     doCheck = false; # test fails
     meta = {
       description = "Perl compiler";
