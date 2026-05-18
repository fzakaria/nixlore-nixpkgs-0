From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prosody: update systemd service type to "notify-reload"
Date: Mon, 18 May 2026 14:16:48 +0000
Message-ID: <521599.patch.964a9bd9810d@nixpkgs.nixlore.dev>
In-Reply-To: <521599@nixpkgs.nixlore.dev>
References: <521599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521599/commits/964a9bd9810d49bab48d55a505a27ad72082217a
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 28b8a06c2271..7081bd73c16e 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -1010,12 +1010,11 @@ in
         {
           User = cfg.user;
           Group = cfg.group;
-          Type = "simple";
+          Type = "notify-reload";
           RuntimeDirectory = "prosody";
           PIDFile = "/run/prosody/prosody.pid";
           Environment = "PROSODY_CONFIG=/run/prosody/prosody.cfg.lua";
           ExecStart = "${lib.getExe cfg.package} -F";
-          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
           Restart = "on-abnormal";
 
           AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
