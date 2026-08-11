From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/eternal-terminal: fix systemd service mis-tracks etserver --daemon
Date: Tue, 11 Aug 2026 07:45:21 +0000
Message-ID: <551376.patch.64ce5ecfd1b9@nixpkgs.nixlore.dev>
In-Reply-To: <551376@nixpkgs.nixlore.dev>
References: <551376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551376/commits/64ce5ecfd1b90c7293478e97a079a943ff6d06b0
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/eternal-terminal.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/eternal-terminal.nix b/nixos/modules/services/networking/eternal-terminal.nix
index c0647d91c69e..6787520bc8de 100644
--- a/nixos/modules/services/networking/eternal-terminal.nix
+++ b/nixos/modules/services/networking/eternal-terminal.nix
@@ -71,8 +71,8 @@ in
         wantedBy = [ "multi-user.target" ];
         after = [ "network.target" ];
         serviceConfig = {
-          Type = "forking";
-          ExecStart = "${pkgs.eternal-terminal}/bin/etserver --daemon --cfgfile=${pkgs.writeText "et.cfg" ''
+          Type = "exec";
+          ExecStart = "${pkgs.eternal-terminal}/bin/etserver --logtostdout --cfgfile=${pkgs.writeText "et.cfg" ''
             ; et.cfg : Config file for Eternal Terminal
             ;
 
@@ -85,7 +85,6 @@ in
             logsize = ${toString cfg.logSize}
           ''}";
           Restart = "on-failure";
-          KillMode = "process";
         };
       };
     };
