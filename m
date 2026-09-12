From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cosmic: don't disable geoclue2's demo agent
Date: Sat, 12 Sep 2026 21:51:10 +0000
Message-ID: <562703.patch.313597197264@nixpkgs.nixlore.dev>
In-Reply-To: <562703@nixpkgs.nixlore.dev>
References: <562703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562703/commits/3135971972648b1b209688b2681697eb5ca41fa0
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cosmic-settings-daemon no longer ships its own geoclue2 agent, so
there's no longer a need to disable services.geoclue2.enableDemoAgent
or whitelist a "geoclue-demo-agent" agent to work around a conflict
with it. Fall back to the geoclue2 module's own defaults (demo agent
enabled) and only set services.geoclue2.enable, as a mkDefault so it
can still be overridden.
---
 nixos/modules/services/desktop-managers/cosmic.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 5be29a2a5f90..743a73aa1669 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -151,17 +151,8 @@ in
     # Required for screen locker
     security.pam.services.cosmic-greeter = { };
 
-    # geoclue2 stuff
-    services.geoclue2.enable = true;
-    # We _do_ use the demo agent in the `cosmic-settings-daemon` package,
-    # but this option also creates a systemd service that conflicts with the
-    # `cosmic-settings-daemon` package's geoclue2 agent. Therefore, disable it.
-    services.geoclue2.enableDemoAgent = false;
-    # As mentioned above, we do use the demo agent. And it needs to be
-    # whitelisted, otherwise it doesn't run.
-    services.geoclue2.whitelistedAgents = [ "geoclue-demo-agent" ]; # whitelist our own geoclue2 agent o
-
     # Good to have defaults
+    services.geoclue2.enable = lib.mkDefault true;
     hardware.bluetooth.enable = lib.mkDefault true;
     networking.networkmanager.enable = lib.mkDefault true;
     services.acpid.enable = lib.mkDefault true;
