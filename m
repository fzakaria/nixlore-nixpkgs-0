From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] nixos/prosody: replace systemd `preStart` with `ExecStartPre`
Date: Mon, 19 Jan 2026 14:25:06 +0000
Message-ID: <481640.patch.630ca81598e6@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/630ca81598e6eebeb2cb9a642d12c2bfaad18d08
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 7081bd73c16e..9dc760524003 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -1001,11 +1001,6 @@ in
       wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ config.environment.etc."prosody/prosody.cfg.lua".source ];
-      preStart = ''
-        ${pkgs.envsubst}/bin/envsubst -i ${
-          config.environment.etc."prosody/prosody.cfg.lua".source
-        } -o /run/prosody/prosody.cfg.lua
-      '';
       serviceConfig = mkMerge [
         {
           User = cfg.user;
@@ -1014,6 +1009,7 @@ in
           RuntimeDirectory = "prosody";
           PIDFile = "/run/prosody/prosody.pid";
           Environment = "PROSODY_CONFIG=/run/prosody/prosody.cfg.lua";
+          ExecStartPre = "${pkgs.envsubst}/bin/envsubst -i /etc/prosody/prosody.cfg.lua -o /run/prosody/prosody.cfg.lua";
           ExecStart = "${lib.getExe cfg.package} -F";
           Restart = "on-abnormal";
 
