From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "nixos/tests/paperless: fix nginx defaulting to the name of the upstream for the Host header"
Date: Wed, 25 Nov 2026 01:03:10 +0000
Message-ID: <592761.patch.ee68bf94d50a@nixpkgs.nixlore.dev>
In-Reply-To: <592761@nixpkgs.nixlore.dev>
References: <592761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592761/commits/ee68bf94d50a11471d65a168af486883e89ec77b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ca97e63dd0962cee3426270975a431fb89ae8ab6.

(cherry picked from commit e6036eb1a08cdac5723f1b23f494c1c73821cce3)
---
 nixos/modules/services/misc/paperless.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 42c171b4f839..8ff9cafcbeb4 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -496,7 +496,6 @@ in
 
         services.nginx = lib.mkIf cfg.configureNginx {
           enable = true;
-          recommendedProxySettings = true;
           upstreams.paperless.servers."${cfg.address}:${toString cfg.port}" = { };
           virtualHosts.${cfg.domain} = {
             forceSSL = lib.mkDefault true;
