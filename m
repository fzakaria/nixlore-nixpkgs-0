From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] linuxPackages_7_2.nct6687d: backport Linux 7.2 strncpy() fix
Date: Wed, 11 Nov 2026 09:14:41 +0000
Message-ID: <586630.patch.939269102c82@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/939269102c8226cdd70d761da87feb8fa5785ef7
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nct6687d/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/nct6687d/default.nix b/pkgs/os-specific/linux/nct6687d/default.nix
index 80a309fa1619..1c26234ef208 100644
--- a/pkgs/os-specific/linux/nct6687d/default.nix
+++ b/pkgs/os-specific/linux/nct6687d/default.nix
@@ -5,6 +5,7 @@
   kernel,
   kernelModuleMakeFlags,
   nix-update-script,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation {
@@ -22,6 +23,13 @@ stdenv.mkDerivation {
     export sourceRoot=$(pwd)/source
   '';
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Fred78290/nct6687d/commit/3aa3f1865b18f0dd739f6ed1abecc1e6f657074c.patch";
+      hash = "sha256-1JFwntv9TDiltm2XRVejPc+qH5JPUb2zy4kKIS7jzv8=";
+    })
+  ];
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = kernelModuleMakeFlags ++ [
