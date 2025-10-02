From: "Charles Duffy" <charles@dyfis.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nats: Shut down gracefully, and prevent automatic restart on deliberate stop
Date: Thu, 02 Oct 2025 16:05:08 +0000
Message-ID: <448023.patch.889b866c82e6@nixpkgs.nixlore.dev>
In-Reply-To: <448023@nixpkgs.nixlore.dev>
References: <448023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448023/commits/889b866c82e6ce965a12bb390782db46259d06db
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SIGUSR2 puts nats-server into "lame-duck mode", where the node hands off leader roles and hands clients off to other nodes.
---
 nixos/modules/services/networking/nats.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nats.nix b/nixos/modules/services/networking/nats.nix
index 57765c9d2449..4508fdc1f339 100644
--- a/nixos/modules/services/networking/nats.nix
+++ b/nixos/modules/services/networking/nats.nix
@@ -138,7 +138,15 @@ in
           Type = "simple";
           ExecStart = "${pkgs.nats-server}/bin/nats-server -c ${configFile}";
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
-          ExecStop = "${pkgs.coreutils}/bin/kill -SIGINT $MAINPID";
+
+          KillMode = "mixed";
+          KillSignal = "SIGUSR2";
+          SuccessExitStatus = [
+            0
+            "SIGUSR2"
+          ];
+
+          TimeoutStopSec = "150"; # must exceed lame_duck_duration, which defaults to 2min
           Restart = "on-failure";
 
           User = cfg.user;
