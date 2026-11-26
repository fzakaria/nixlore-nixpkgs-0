From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] hailo8-firmware: fix install path
Date: Thu, 26 Nov 2026 08:31:34 +0000
Message-ID: <593490.patch.3f72182e4baa@nixpkgs.nixlore.dev>
In-Reply-To: <593490@nixpkgs.nixlore.dev>
References: <593490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593490/commits/3f72182e4baa73319b7ddc072edb95a9f74a98d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit abafc17d66f9c28d47752396b9c9a89b58e7a0de)
---
 pkgs/by-name/ha/hailo8-firmware/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hailo8-firmware/package.nix b/pkgs/by-name/ha/hailo8-firmware/package.nix
index ef12f345d5a7..a5bf99ec5273 100644
--- a/pkgs/by-name/ha/hailo8-firmware/package.nix
+++ b/pkgs/by-name/ha/hailo8-firmware/package.nix
@@ -24,8 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/lib/firmware
-    cp -a $src $out/lib/firmware/hailo8_fw.bin
+    install -Dm644 "$src" "$out/lib/firmware/hailo/hailo8_fw.bin"
 
     runHook postInstall
   '';
