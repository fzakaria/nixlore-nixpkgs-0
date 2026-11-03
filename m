From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-rules-dat: use symlink
Date: Tue, 03 Nov 2026 14:35:46 +0000
Message-ID: <582704.patch.67fa42cb8469@nixpkgs.nixlore.dev>
In-Reply-To: <582704@nixpkgs.nixlore.dev>
References: <582704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582704/commits/67fa42cb84696c034df5e5a70c8fce8c9b1fb031
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-rules-dat/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
index 893279426a2d..744b29777812 100644
--- a/pkgs/by-name/v2/v2ray-rules-dat/package.nix
+++ b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
@@ -16,8 +16,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm444 ${finalAttrs.passthru.geoipDat} $out/share/v2ray/geoip.dat
-    install -Dm444 ${finalAttrs.passthru.geositeDat} $out/share/v2ray/geosite.dat
+    mkdir -p $out/share/v2ray
+    ln -s ${finalAttrs.passthru.geoipDat} $out/share/v2ray/geoip.dat
+    ln -s ${finalAttrs.passthru.geositeDat} $out/share/v2ray/geosite.dat
 
     runHook postInstall
   '';
