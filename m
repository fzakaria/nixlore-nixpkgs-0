From: "Glen Huang" <me@glenhuang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnsmasq: make dnsmasq --test test the config file
Date: Thu, 17 Jul 2025 05:55:46 +0000
Message-ID: <426004.patch.9d50f2dd2fd1@nixpkgs.nixlore.dev>
In-Reply-To: <426004@nixpkgs.nixlore.dev>
References: <426004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426004/commits/9d50f2dd2fd1b2cb793caf4467f64883abfe9043
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it's testing an empty configuration
---
 nixos/modules/services/networking/dnsmasq.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
index b345b51d4bda..605c4666ab60 100644
--- a/nixos/modules/services/networking/dnsmasq.nix
+++ b/nixos/modules/services/networking/dnsmasq.nix
@@ -173,7 +173,7 @@ in
         touch ${stateDir}/dnsmasq.leases
         chown -R dnsmasq ${stateDir}
         ${lib.optionalString cfg.resolveLocalQueries "touch /etc/dnsmasq-{conf,resolv}.conf"}
-        dnsmasq --test
+        dnsmasq --test -C ${cfg.configFile}
       '';
       serviceConfig = {
         Type = "dbus";
