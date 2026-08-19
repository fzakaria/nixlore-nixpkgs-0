From: "Shell Chen" <w27@sorz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.ena: fix build against Linux 7.2
Date: Wed, 19 Aug 2026 11:19:20 +0000
Message-ID: <554254.patch.d7471b77a47c@nixpkgs.nixlore.dev>
In-Reply-To: <554254@nixpkgs.nixlore.dev>
References: <554254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554254/commits/d7471b77a47c4d6b4aaeaed1c0982b50dd507f24
X-GitHub-Login: sorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`page_pool_get_stats()` got changed to return void on Linux 7.2.
This applies patch to remove the return value checking in ena.
---
 pkgs/os-specific/linux/ena/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index fe9f85cb0599..9a4b09eaacf3 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   gitUpdater,
   kernel,
   kernelModuleMakeFlags,
@@ -23,6 +24,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   hardeningDisable = [ "pic" ];
 
+  patches = [
+    # Linux 7.2 signature change
+    # https://github.com/amzn/amzn-drivers/pull/384
+    (fetchpatch2 {
+      url = "https://github.com/amzn/amzn-drivers/commit/907a1686e35458b8e3bc5b406609473bee7da39a.patch";
+      hash = "sha256-KG85r4m868mc6+QlBdoE06FQcSG2JiDPFHjfRgxfkHY=";
+    })
+  ];
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
   makeFlags = kernelModuleMakeFlags;
 
