From: "Mike Kusold" <git@mikekusold.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/tailscale-service: assign maintainer
Date: Thu, 27 Nov 2025 06:44:20 +0000
Message-ID: <465512.patch.aec54343c93d@nixpkgs.nixlore.dev>
In-Reply-To: <465512@nixpkgs.nixlore.dev>
References: <465512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465512/commits/aec54343c93de98cc47d2166eda4b71a300413a2
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale-services.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/tailscale-services.nix b/nixos/modules/services/networking/tailscale-services.nix
index adaf9a70762f..e6c70bd2ac6b 100644
--- a/nixos/modules/services/networking/tailscale-services.nix
+++ b/nixos/modules/services/networking/tailscale-services.nix
@@ -170,6 +170,10 @@ let
   enabledServices = filterAttrs (_: serviceCfg: serviceCfg.enable) cfg;
 in
 {
+  meta.maintainers = with maintainers; [
+    kusold
+  ];
+
   options = {
     services.tailscale.service = mkOption {
       type = types.attrsOf (
