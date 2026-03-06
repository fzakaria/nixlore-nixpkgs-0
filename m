From: "Luna Schwalbe" <dev@luna.gl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kmonad: disable service restart
Date: Fri, 06 Mar 2026 11:33:33 +0000
Message-ID: <497182.patch.060be144e0a2@nixpkgs.nixlore.dev>
In-Reply-To: <497182@nixpkgs.nixlore.dev>
References: <497182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497182/commits/060be144e0a2417629e232cd038a3db5072e2c69
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path unit is responsible for starting the service whenever the specified path exists.
Restart=always effectively does nothing while the path exists, and only restarts the service unnecessarily when it doesn't.
Combined with a delay starting at 2 seconds, we never hit the configured start limit and kept indefinitely restarting the service.
This in turn also makes things like `nixos-rebuild switch` fail if it believes the service needs to be restarted.
---
 nixos/modules/services/hardware/kmonad.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/hardware/kmonad.nix b/nixos/modules/services/hardware/kmonad.nix
index d1b34e2a03ae..197101051a1f 100644
--- a/nixos/modules/services/hardware/kmonad.nix
+++ b/nixos/modules/services/hardware/kmonad.nix
@@ -146,11 +146,8 @@ let
           ${lib.getExe cfg.package} ${mkCfg keyboard} \
             ${utils.escapeSystemdExecArgs cfg.extraArgs}
         '';
-        Restart = "always";
-        # Restart at increasing intervals from 2s to 1m
-        RestartSec = 2;
-        RestartSteps = 30;
-        RestartMaxDelaySec = "1min";
+        # Restarts are initiated by the accompanying path unit. See systemd.path(5).
+        Restart = "no";
         Nice = -20;
         DynamicUser = true;
         User = "kmonad";
