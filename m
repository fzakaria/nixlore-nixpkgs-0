From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] netbsd.compat: fix LLVM builds
Date: Wed, 24 Sep 2025 16:37:47 +0000
Message-ID: <445833.patch.5395707f5e06@nixpkgs.nixlore.dev>
In-Reply-To: <445833@nixpkgs.nixlore.dev>
References: <445833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445833/commits/5395707f5e06264f2dd25f9ea8bb8f1d291036d0
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
index 747457afa821..017a28e616b7 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
@@ -11,6 +11,7 @@
   netbsdSetupHook,
   makeMinimal,
   version,
+  buildPackages,
 }:
 
 mkDerivation (
@@ -78,6 +79,10 @@ mkDerivation (
         # GNU objcopy produces broken .a libs which won't link into dependers.
         # Makefiles only invoke `$OBJCOPY -x/-X`, so cctools strip works here.
         "OBJCOPY=${cctools}/bin/strip"
+      ]
+      # LLVM Strip fails on md2.o test
+      ++ lib.optionals stdenv.hostPlatform.useLLVM [
+        "OBJCOPY=${buildPackages.binutils}/bin/${stdenv.cc.bintools.targetPrefix}strip"
       ];
     env.RENAME = "-D";
 
