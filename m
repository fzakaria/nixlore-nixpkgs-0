From: "Ashley Mensah" <ashleyamo982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] nixos/netbird: fix relay server default package
Date: Thu, 05 Feb 2026 18:04:07 +0000
Message-ID: <487367.patch.6c35fdfd416e@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367/commits/6c35fdfd416ecf0583223e4af0221d40a13ca069
X-GitHub-Login: shuuri-labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relay module defaulted to pkgs.netbird (the client package), which
does not contain the netbird-relay binary. Use pkgs.netbird-relay to
match the pattern of the other server modules (signal, management,
dashboard).
---
 nixos/modules/services/networking/netbird/relay.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird/relay.nix b/nixos/modules/services/networking/netbird/relay.nix
index 1defe5f9ac60..6ecaf6383040 100644
--- a/nixos/modules/services/networking/netbird/relay.nix
+++ b/nixos/modules/services/networking/netbird/relay.nix
@@ -36,7 +36,7 @@ in
   options.services.netbird.server.relay = {
     enable = mkEnableOption "NetBird Relay Server";
 
-    package = mkPackageOption pkgs "netbird" { };
+    package = mkPackageOption pkgs "netbird-relay" { };
 
     port = mkOption {
       type = port;
