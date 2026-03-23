From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.lkrg: add patch to support kernel 6.19
Date: Mon, 23 Mar 2026 20:38:11 +0000
Message-ID: <502808.patch.559cd2ae8d6f@nixpkgs.nixlore.dev>
In-Reply-To: <502808@nixpkgs.nixlore.dev>
References: <502808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502808/commits/559cd2ae8d6ffd18b8a65b96b70c500e63437afb
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lkrg has unreleased changes that fix building for 6.19. See https://github.com/lkrg-org/lkrg/issues/452.
---
 pkgs/os-specific/linux/lkrg/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/lkrg/default.nix b/pkgs/os-specific/linux/lkrg/default.nix
index 734a8cef3f7f..adea87866dc8 100644
--- a/pkgs/os-specific/linux/lkrg/default.nix
+++ b/pkgs/os-specific/linux/lkrg/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   kernel,
   kernelModuleMakeFlags,
 }:
@@ -22,6 +23,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Eb0+rgbI+gbY1NjVyPLB6kZgDsYoSCxjy162GophiMI=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "0001-kernel-6_19-fixes.patch";
+      url = "https://github.com/lkrg-org/lkrg/commit/b8b1418a6c1e7229cdf3dfa020fcc4945e108d83.patch";
+      hash = "sha256-mLsgcHWL0e9/XNMGf3zuXRAFQHudoXW5ME0Y4ptE4vw=";
+    })
+  ];
+
   hardeningDisable = [ "pic" ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
