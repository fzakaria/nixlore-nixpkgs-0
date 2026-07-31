From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/servarr: disable dotnet diagnostic port
Date: Fri, 31 Jul 2026 02:09:27 +0000
Message-ID: <547611.patch.992a5afdcc74@nixpkgs.nixlore.dev>
In-Reply-To: <547611@nixpkgs.nixlore.dev>
References: <547611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547611/commits/992a5afdcc749a8cd043037927bf4883f16237d2
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This diagnostic port allows dumping memory from the running process,
as well as altering program execution. As such, it should not be left
enabled on a production deployment.

Given that processes are running in separate users/groups, and that
radarr and sonarr are using PrivateTmp, it is unlikely other processes
can connect to diagnostic port, but it is still good defence-in-depth to
disable it.

This commit disables the diagnostic port (and profiler and EventPipe
diagnostics) on lidarr, prowlarr, radarr, readarr, sonarr, and whisparr.
---
 nixos/modules/services/misc/servarr/lidarr.nix           | 2 +-
 nixos/modules/services/misc/servarr/prowlarr.nix         | 9 ++++++---
 nixos/modules/services/misc/servarr/radarr.nix           | 2 +-
 nixos/modules/services/misc/servarr/readarr.nix          | 3 ++-
 nixos/modules/services/misc/servarr/settings-options.nix | 5 +++++
 nixos/modules/services/misc/servarr/sonarr.nix           | 2 +-
 nixos/modules/services/misc/servarr/whisparr.nix         | 3 ++-
 7 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
index 09df550fb2cd..b2c70cfa189f 100644
--- a/nixos/modules/services/misc/servarr/lidarr.nix
+++ b/nixos/modules/services/misc/servarr/lidarr.nix
@@ -61,7 +61,7 @@ in
       description = "Lidarr";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "LIDARR" cfg.settings;
+      environment = servarr.mkServarrSettingsEnvVars "LIDARR" cfg.settings // servarr.commonDotnetEnvVars;
 
       serviceConfig = {
         Type = "simple";
diff --git a/nixos/modules/services/misc/servarr/prowlarr.nix b/nixos/modules/services/misc/servarr/prowlarr.nix
index 2ab36b5a881e..d15e52c29244 100644
--- a/nixos/modules/services/misc/servarr/prowlarr.nix
+++ b/nixos/modules/services/misc/servarr/prowlarr.nix
@@ -45,9 +45,12 @@ in
         description = "Prowlarr";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
-        environment = servarr.mkServarrSettingsEnvVars "PROWLARR" cfg.settings // {
-          HOME = "/var/empty";
-        };
+        environment =
+          servarr.mkServarrSettingsEnvVars "PROWLARR" cfg.settings
+          // servarr.commonDotnetEnvVars
+          // {
+            HOME = "/var/empty";
+          };
 
         serviceConfig = {
           Type = "simple";
diff --git a/nixos/modules/services/misc/servarr/radarr.nix b/nixos/modules/services/misc/servarr/radarr.nix
index a394dacc5e31..e93cc88294d7 100644
--- a/nixos/modules/services/misc/servarr/radarr.nix
+++ b/nixos/modules/services/misc/servarr/radarr.nix
@@ -55,7 +55,7 @@ in
       description = "Radarr";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "RADARR" cfg.settings;
+      environment = servarr.mkServarrSettingsEnvVars "RADARR" cfg.settings // servarr.commonDotnetEnvVars;
 
       serviceConfig = {
         Type = "simple";
diff --git a/nixos/modules/services/misc/servarr/readarr.nix b/nixos/modules/services/misc/servarr/readarr.nix
index 3933ec0305f4..eef1a721004e 100644
--- a/nixos/modules/services/misc/servarr/readarr.nix
+++ b/nixos/modules/services/misc/servarr/readarr.nix
@@ -61,7 +61,8 @@ in
       description = "Readarr";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "READARR" cfg.settings;
+      environment =
+        servarr.mkServarrSettingsEnvVars "READARR" cfg.settings // servarr.commonDotnetEnvVars;
 
       serviceConfig = {
         Type = "simple";
diff --git a/nixos/modules/services/misc/servarr/settings-options.nix b/nixos/modules/services/misc/servarr/settings-options.nix
index 0dc39b9d4c06..87184434daab 100644
--- a/nixos/modules/services/misc/servarr/settings-options.nix
+++ b/nixos/modules/services/misc/servarr/settings-options.nix
@@ -85,4 +85,9 @@
       (lib.collect (x: lib.isString x.name or false && lib.isString x.value or false))
       lib.listToAttrs
     ];
+
+  commonDotnetEnvVars = {
+    # Disable debug socket: https://github.com/dotnet/docs/blob/6b96e8456f7eb67f7a4df6b25ad2d298fdc0989f/docs/core/diagnostics/diagnostic-port.md#security-considerations
+    DOTNET_EnableDiagnostics = "0";
+  };
 }
diff --git a/nixos/modules/services/misc/servarr/sonarr.nix b/nixos/modules/services/misc/servarr/sonarr.nix
index a54d00097dd8..5d2aa6e8f1e7 100644
--- a/nixos/modules/services/misc/servarr/sonarr.nix
+++ b/nixos/modules/services/misc/servarr/sonarr.nix
@@ -74,7 +74,7 @@ in
       description = "Sonarr";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "SONARR" cfg.settings;
+      environment = servarr.mkServarrSettingsEnvVars "SONARR" cfg.settings // servarr.commonDotnetEnvVars;
       serviceConfig = {
         Type = "simple";
         User = cfg.user;
diff --git a/nixos/modules/services/misc/servarr/whisparr.nix b/nixos/modules/services/misc/servarr/whisparr.nix
index b686c8a76691..bbf1159f4e42 100644
--- a/nixos/modules/services/misc/servarr/whisparr.nix
+++ b/nixos/modules/services/misc/servarr/whisparr.nix
@@ -53,7 +53,8 @@ in
       description = "Whisparr";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      environment = servarr.mkServarrSettingsEnvVars "WHISPARR" cfg.settings;
+      environment =
+        servarr.mkServarrSettingsEnvVars "WHISPARR" cfg.settings // servarr.commonDotnetEnvVars;
 
       serviceConfig = {
         Type = "simple";
