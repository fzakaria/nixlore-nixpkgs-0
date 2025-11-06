From: =?utf-8?q?Fr=C3=A9d=C3=A9ric_Christ?= <dev@ntr.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/traccar: update default config
Date: Thu, 06 Nov 2025 21:35:07 +0000
Message-ID: <459267.patch.676697d35951@nixpkgs.nixlore.dev>
In-Reply-To: <459267@nixpkgs.nixlore.dev>
References: <459267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459267/commits/676697d35951582d78e5dd9325f4dad9030ce3c6
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to an upstream change, traccar tries to create an `override`
directory in it's working directory. Since traccar's working
directory is read-only in this NixOS module, traccar crashes.

This contribution resolves this by setting the `web.override`
configuration to a directory below traccar's state directory.
---
 nixos/modules/services/monitoring/traccar.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/monitoring/traccar.nix b/nixos/modules/services/monitoring/traccar.nix
index 9ff8e01e91c7..e1e73dc93e02 100644
--- a/nixos/modules/services/monitoring/traccar.nix
+++ b/nixos/modules/services/monitoring/traccar.nix
@@ -35,8 +35,7 @@ let
       user = "sa";
     };
     logger.console = "true";
-    media.path = "${stateDirectory}/media";
-    templates.root = "${stateDirectory}/templates";
+    web.override = "${stateDirectory}/override";
   };
 
 in
@@ -95,11 +94,9 @@ in
         wants = [ "network-online.target" ];
 
         preStart = ''
-          # Copy new templates into our state directory.
-          cp -a --update=none ${pkgs.traccar}/templates ${stateDirectory}
           test -f '${configFilePath}' && rm -f '${configFilePath}'
 
-          # Substitute the configFile from Envvars read from EnvironmentFile
+          # Perform envvars substition read from environmentFile
           old_umask=$(umask)
           umask 0177
           ${lib.getExe pkgs.envsubst} \
@@ -110,6 +107,7 @@ in
 
         serviceConfig = {
           DynamicUser = true;
+          WorkingDirectory = "${pkgs.traccar}";
           EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
           ExecStart = "${lib.getExe pkgs.traccar} ${configFilePath}";
           LockPersonality = true;
@@ -132,11 +130,6 @@ in
           StateDirectory = "traccar";
           SuccessExitStatus = 143;
           Type = "simple";
-          # Set the working directory to traccar's package.
-          # Traccar only searches for the DB migrations relative to it's WorkingDirectory and nothing worked to
-          # work around this. To avoid copying the migrations over to the state directory, we use the package as
-          # WorkingDirectory.
-          WorkingDirectory = "${pkgs.traccar}";
         };
       };
     };
