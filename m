From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/53] crc64fast-nvme: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:19 +0000
Message-ID: <598188.patch.26f385b9b306@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/26f385b9b3068af539254b7f5a1a1ab6a3a92c04
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crc64fast-nvme/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cr/crc64fast-nvme/package.nix b/pkgs/by-name/cr/crc64fast-nvme/package.nix
index 32661b4c8b10..34ead1de2afe 100644
--- a/pkgs/by-name/cr/crc64fast-nvme/package.nix
+++ b/pkgs/by-name/cr/crc64fast-nvme/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "crc64fast-nvme";
@@ -27,6 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 crc64fast_nvme.h -t $out/include/
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "SIMD accelerated carryless-multiplication CRC-64/NVME checksum computation (based on Intel's PCLMULQDQ paper)";
     homepage = "https://github.com/awesomized/crc64fast-nvme";
