From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.lkrg: fix build with linux 7.2
Date: Tue, 29 Sep 2026 20:40:44 +0000
Message-ID: <568376.patch.37ce2f3a624d@nixpkgs.nixlore.dev>
In-Reply-To: <568376@nixpkgs.nixlore.dev>
References: <568376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568376/commits/37ce2f3a624d9be62e9d0d8c610fe4e8a0993930
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-1)
---
 pkgs/os-specific/linux/lkrg/default.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/os-specific/linux/lkrg/default.nix b/pkgs/os-specific/linux/lkrg/default.nix
index d4f6ca01c4c8..fe62273bfb0b 100644
--- a/pkgs/os-specific/linux/lkrg/default.nix
+++ b/pkgs/os-specific/linux/lkrg/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   kernel,
   kernelModuleMakeFlags,
 }:
@@ -22,6 +23,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-j/0iK/I+pj69Z39lZJFaCQ3WxzZL6663Kxy4Sf46tOo=";
   };
 
+  patches = [
+    # Fix build with Linux 7.2
+    (fetchpatch2 {
+      name = "fix-build-with-kernel-7.2.patch";
+      url = "https://github.com/lkrg-org/lkrg/commit/72495a45d85ca9c1881f7b5ac34837b2948b0a22.patch?full_index=1";
+      hash = "sha256-0M18Q9aCw13ZxwwJfIcbd7668WCKgENM2Ft+ZDmsw6M=";
+    })
+    (fetchpatch2 {
+      name = "use-memcpy-instead-of-strncpy.patch";
+      url = "https://github.com/lkrg-org/lkrg/commit/ae1edab2984db76969343e1c4661a3103fbe0566.patch?full_index=1";
+      hash = "sha256-hD6X6o4fq51lh9G9t7K0jhV4nhfJs/Q8j494h10GRII=";
+    })
+  ];
+
   hardeningDisable = [ "pic" ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
