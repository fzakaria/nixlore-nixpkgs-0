From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mission-center: add libdrm to the wrapper to fix GPU stats on AMD GPUs
Date: Wed, 03 Sep 2025 08:30:46 +0000
Message-ID: <439782.patch.2d1d7cb0bbd6@nixpkgs.nixlore.dev>
In-Reply-To: <439782@nixpkgs.nixlore.dev>
References: <439782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439782/commits/2d1d7cb0bbd64f33da32a6be5da352fc426eaea1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mission-center/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/mission-center/package.nix b/pkgs/by-name/mi/mission-center/package.nix
index e6d97bde9a92..032229f82a60 100644
--- a/pkgs/by-name/mi/mission-center/package.nix
+++ b/pkgs/by-name/mi/mission-center/package.nix
@@ -176,6 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           # Make sure libGL libvulkan can be found by dlopen()
           libGL
+          libdrm
           vulkan-loader
         ]
       }"
