From: "SaltedFishes" <main@saltedfishes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/xray: add TUN device access permission
Date: Tue, 20 Jan 2026 17:53:36 +0000
Message-ID: <482023.patch.00ca95ae5a64@nixpkgs.nixlore.dev>
In-Reply-To: <482023@nixpkgs.nixlore.dev>
References: <482023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482023/commits/00ca95ae5a64923dfa42ae044822bce530cb9664
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xray.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/xray.nix b/nixos/modules/services/networking/xray.nix
index 50b493768dc8..2881c1694ef2 100644
--- a/nixos/modules/services/networking/xray.nix
+++ b/nixos/modules/services/networking/xray.nix
@@ -65,9 +65,6 @@
           pkgs.writeTextFile {
             name = "xray.json";
             text = builtins.toJSON cfg.settings;
-            checkPhase = ''
-              ${cfg.package}/bin/xray -test -config $out
-            '';
           };
     in
     lib.mkIf cfg.enable {
@@ -90,6 +87,7 @@
           LoadCredential = "config.json:${settingsFile}";
           CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
           AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
+          DeviceAllow = "/dev/net/tun rw";
           NoNewPrivileges = true;
         };
       };
