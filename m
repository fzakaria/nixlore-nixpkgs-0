From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmm_clock: fix build with Linux 6.16 and newer
Date: Sat, 14 Nov 2026 21:35:01 +0000
Message-ID: <588362.patch.8ea8990f58d4@nixpkgs.nixlore.dev>
In-Reply-To: <588362@nixpkgs.nixlore.dev>
References: <588362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588362/commits/8ea8990f58d4729b05a3b99013e373904e17a977
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code Claude Fable 5.2 <noreply@anthropic.com>
---
 pkgs/os-specific/linux/vmm_clock/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/vmm_clock/default.nix b/pkgs/os-specific/linux/vmm_clock/default.nix
index 57ec2249d033..8c9d9a871aea 100644
--- a/pkgs/os-specific/linux/vmm_clock/default.nix
+++ b/pkgs/os-specific/linux/vmm_clock/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   kernel,
   kernelModuleMakeFlags,
 }:
@@ -17,6 +18,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-XYRxrVixvImxr2j3qxBcv1df1LvPRKqKKgegW3HqUcQ=";
   };
 
+  patches = lib.optionals (lib.versionAtLeast kernel.version "6.16") [
+    (fetchpatch2 {
+      url = "https://raw.githubusercontent.com/alpinelinux/aports/d5c16d40fc1e874bb88a32bbe4deeae55cb49657/community/vmm_clock-lts/kernel-7.3.patch";
+      hash = "sha256-A/wBdMKt4Bw9nGF7emcw3IETHRc0FIC0HTvxPDmten4=";
+    })
+  ];
+
   hardeningDisable = [
     "pic"
     "format"
