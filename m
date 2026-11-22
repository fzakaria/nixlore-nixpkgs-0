From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/paperless: fix nginx defaulting to the name of the upstream for the Host header
Date: Sun, 22 Nov 2026 03:43:31 +0000
Message-ID: <591575.patch.ca97e63dd096@nixpkgs.nixlore.dev>
In-Reply-To: <591575@nixpkgs.nixlore.dev>
References: <591575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591575/commits/ca97e63dd0962cee3426270975a431fb89ae8ab6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperless.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 289e5a86102c..52a97eff1131 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -490,6 +490,7 @@ in
 
         services.nginx = lib.mkIf cfg.configureNginx {
           enable = true;
+          recommendedProxySettings = true;
           upstreams.paperless.servers."${cfg.address}:${toString cfg.port}" = { };
           virtualHosts.${cfg.domain} = {
             forceSSL = lib.mkDefault true;
