From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/lxd-image-server: set reload trigger in systemd unit
Date: Sat, 11 Oct 2025 06:46:57 +0000
Message-ID: <450916.patch.075555ec7035@nixpkgs.nixlore.dev>
In-Reply-To: <450916@nixpkgs.nixlore.dev>
References: <450916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450916/commits/075555ec703583bb9efc40322c5ca48073839e09
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/lxd-image-server.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/lxd-image-server.nix b/nixos/modules/services/networking/lxd-image-server.nix
index 34f6ace072b2..7867c831e62b 100644
--- a/nixos/modules/services/networking/lxd-image-server.nix
+++ b/nixos/modules/services/networking/lxd-image-server.nix
@@ -78,6 +78,8 @@ in
           ${pkgs.lxd-image-server}/bin/lxd-image-server watch
         '';
 
+        reloadTriggers = [ config.environment.etc."lxd-image-server/config.toml".source ];
+
         serviceConfig = {
           User = "lxd-image-server";
           Group = cfg.group;
