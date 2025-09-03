From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Fix configuration path for networking firewall
Date: Wed, 03 Sep 2025 00:05:17 +0000
Message-ID: <439746.patch.7a586182aff5@nixpkgs.nixlore.dev>
In-Reply-To: <439746@nixpkgs.nixlore.dev>
References: <439746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439746/commits/7a586182aff58dcc350dca7808b8f3024cc607f4
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/aria2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
index 8301aaf18202..295d7dccd43f 100644
--- a/nixos/modules/services/networking/aria2.nix
+++ b/nixos/modules/services/networking/aria2.nix
@@ -182,7 +182,7 @@ in
   # Need to open ports for proper functioning
   # Note: As we do not have a dedicated programs.aria2.openPorts, people may use services.aria2.openPorts even when !cfg.enable,
   # to allow bittorrent to work with ad-hoc invocations of aria2c.
-  networking.firewall = lib.mkIf cfg.openPorts {
+  config.networking.firewall = lib.mkIf cfg.openPorts {
     allowedUDPPortRanges = config.services.aria2.settings.listen-port;
     allowedTCPPorts = lib.mkIf config.services.aria2.settings.enable-rpc [ config.services.aria2.settings.rpc-listen-port ];
   };
