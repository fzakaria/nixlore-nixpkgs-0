From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/networkd: reload when netdev config changes
Date: Mon, 30 Nov 2026 19:15:05 +0000
Message-ID: <595739.patch.8099259ff0c7@nixpkgs.nixlore.dev>
In-Reply-To: <595739@nixpkgs.nixlore.dev>
References: <595739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595739/commits/8099259ff0c75126adaa3e679a1a6ab4fd319975
X-GitHub-Login: xqtc161
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd v257 introduced graceful reloads of netdevs
see here: https://github.com/systemd/systemd/releases/tag/v257
---
 nixos/modules/system/boot/networkd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 4db3f73133a5..b535b4856256 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -4235,7 +4235,8 @@ let
 
         systemd.services.systemd-networkd =
           let
-            isReloadableUnitFileName = unitFileName: strings.hasSuffix ".network" unitFileName;
+            isReloadableUnitFileName =
+              unitFileName: strings.hasSuffix ".network" unitFileName || strings.hasSuffix ".netdev" unitFileName;
             reloadableUnitFiles = attrsets.filterAttrs (k: v: isReloadableUnitFileName k) unitFiles;
             nonReloadableUnitFiles = attrsets.filterAttrs (k: v: !isReloadableUnitFileName k) unitFiles;
             unitFileSources = unitFiles: map (x: x.source) (attrValues unitFiles);
