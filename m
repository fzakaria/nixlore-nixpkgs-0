From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.horizon-card: fix entrypoint
Date: Thu, 14 May 2026 02:08:25 +0000
Message-ID: <519981.patch.30aa16295f49@nixpkgs.nixlore.dev>
In-Reply-To: <519981@nixpkgs.nixlore.dev>
References: <519981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519981/commits/30aa16295f49deea44bee947552d9ddf9a11d2a1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/horizon-card/package.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
index 7664dfc4f47a..1c4aed328a8d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/horizon-card/package.nix
@@ -48,6 +48,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.entrypoint = "lovelace-horizon-card.js";
+
   meta = {
     description = "Sun Card successor: Visualize the position of the Sun over the horizon";
     homepage = "https://github.com/rejuvenate/lovelace-horizon-card";
