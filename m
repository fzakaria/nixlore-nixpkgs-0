From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tor: add obfs4Package option
Date: Thu, 13 Nov 2025 18:53:38 +0000
Message-ID: <461333.patch.1910e55108f3@nixpkgs.nixlore.dev>
In-Reply-To: <461333@nixpkgs.nixlore.dev>
References: <461333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461333/commits/1910e55108f394d4935b8d7652ebe88050cbc018
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 3c421dddd88f..1c2cc65862e6 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -456,6 +456,8 @@ in
 
       package = lib.mkPackageOption pkgs "tor" { };
 
+      obfs4Package = lib.mkPackageOption pkgs "obfs4" { };
+
       enableGeoIP =
         lib.mkEnableOption ''
           use of GeoIP databases.
@@ -1253,7 +1255,7 @@ in
               BridgeRelay = true;
               ExtORPort.port = lib.mkDefault "auto";
               ServerTransportPlugin.transports = lib.mkDefault [ "obfs4" ];
-              ServerTransportPlugin.exec = lib.mkDefault "${lib.getExe pkgs.obfs4} managed";
+              ServerTransportPlugin.exec = lib.mkDefault "${lib.getExe cfg.obfs4Package} managed";
             }
         // lib.optionalAttrs (cfg.relay.role == "private-bridge") {
           ExtraInfoStatistics = false;
