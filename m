From: "Glen Huang" <me@glenhuang.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolveconf: not resetting package
Date: Sat, 19 Jul 2025 03:01:10 +0000
Message-ID: <426557.patch.7454288c9186@nixpkgs.nixlore.dev>
In-Reply-To: <426557@nixpkgs.nixlore.dev>
References: <426557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426557/commits/7454288c9186ba712980c4c25cd43779e23b84c3
X-GitHub-Login: hgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package already has a default value, there is no need to reset it
---
 nixos/modules/config/resolvconf.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
index f9c9d04b3fbe..c8e7abf2f860 100644
--- a/nixos/modules/config/resolvconf.nix
+++ b/nixos/modules/config/resolvconf.nix
@@ -175,8 +175,6 @@ in
 
       networking.resolvconf.subscriberFiles = [ "/etc/resolv.conf" ];
 
-      networking.resolvconf.package = pkgs.openresolv;
-
       environment.systemPackages = [ cfg.package ];
 
       systemd.services.resolvconf = {
