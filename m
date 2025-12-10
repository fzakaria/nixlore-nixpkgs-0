From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.xpad-noone: fix build
Date: Wed, 10 Dec 2025 15:29:42 +0000
Message-ID: <469622.patch.191130431fcb@nixpkgs.nixlore.dev>
In-Reply-To: <469622@nixpkgs.nixlore.dev>
References: <469622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469622/commits/191130431fcb021ecd1ab327eb6749035736e4ec
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xpad-noone/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/xpad-noone/default.nix b/pkgs/os-specific/linux/xpad-noone/default.nix
index 7851edfc368f..a135da524779 100644
--- a/pkgs/os-specific/linux/xpad-noone/default.nix
+++ b/pkgs/os-specific/linux/xpad-noone/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   kernel,
   kernelModuleMakeFlags,
 }:
@@ -23,6 +24,15 @@ stdenv.mkDerivation (finalAttr: {
 
   makeFlags = kernelModuleMakeFlags;
 
+  patches = [
+    # https://github.com/medusalix/xpad-noone/pull/9
+    (fetchpatch2 {
+      name = "remove-usage-of-deprecated-ida-simple-xx-api.patch";
+      url = "https://github.com/medusalix/xpad-noone/commit/e0f6ad5f2fabd5f8e74796a87154c92c8e9b6068.patch";
+      hash = "sha256-7Ye/rd51RpzThgts8R5RT0CRVvx5bKmy5i0KPidic30=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace Makefile --replace-fail "/lib/modules/\$(shell uname -r)/build" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
   '';
