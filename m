From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] hailo8-firmware: fix install path
Date: Tue, 24 Nov 2026 17:33:46 +0000
Message-ID: <592652.patch.abafc17d66f9@nixpkgs.nixlore.dev>
In-Reply-To: <592652@nixpkgs.nixlore.dev>
References: <592652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592652/commits/abafc17d66f9c28d47752396b9c9a89b58e7a0de
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
