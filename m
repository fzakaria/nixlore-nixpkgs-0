From: "Abdelhakim Qbaich" <abdelhakim@qbaich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Supporting containers in GitHub runners
Date: Sun, 14 Sep 2025 16:51:09 +0000
Message-ID: <442946.patch.8a764d25a97d@nixpkgs.nixlore.dev>
In-Reply-To: <442946@nixpkgs.nixlore.dev>
References: <442946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442946/commits/8a764d25a97d11f01c0e1e611eaf54eec014a1fb
X-GitHub-Login: abdelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../github-runner/options.nix                 | 15 +++++++++++++++
 .../github-runner/service.nix                 | 19 +++++++++++++++++--
 2 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/github-runner/options.nix b/nixos/modules/services/continuous-integration/github-runner/options.nix
index b5c8d5d291d5..4c08ffbd3563 100644
--- a/nixos/modules/services/continuous-integration/github-runner/options.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/options.nix
@@ -162,6 +162,21 @@
               default = [ ];
             };
 
+            enableContainers = lib.mkOption {
+              type = lib.types.bool;
+              default = false;
+              description = ''
+                Enable basic container (Docker) support for this runner.
+
+                When enabled, the service definition will be adjusted to allow
+                running container-based GitHub Actions steps.
+
+                This assumes you already have a working Docker daemon on the host
+                (e.g. `virtualisation.docker.enable = true`) and that the runner should
+                talk to it via `/var/run/docker.sock`.
+              '';
+            };
+
             extraEnvironment = lib.mkOption {
               type = lib.types.attrs;
               description = ''
diff --git a/nixos/modules/services/continuous-integration/github-runner/service.nix b/nixos/modules/services/continuous-integration/github-runner/service.nix
index d40b51da0eef..a8ad62c0d782 100644
--- a/nixos/modules/services/continuous-integration/github-runner/service.nix
+++ b/nixos/modules/services/continuous-integration/github-runner/service.nix
@@ -17,6 +17,15 @@
           assertion = cfg.group == null || cfg.user != null;
           message = ''`services.github-runners.${name}`: Setting `group` while leaving `user` unset runs the service as `root`. If this is really what you want, set `user = "root"` explicitly'';
         }
+        {
+          assertion =
+            cfg.enableContainers
+            && !(
+              config.virtualisation.docker.enable
+              && builtins.elem "/run/docker.sock" config.virtualisation.docker.listenOptions
+            );
+          message = ''`services.github-runners.${name}`: Setting `enableContainers` requires Docker to be enabled with socket access. Please ensure `virtualisation.docker.enable = true` and that "/run/docker.sock" is in `virtualisation.docker.listenOptions`'';
+        }
       ]
     )
   );
@@ -50,11 +59,12 @@
         description = "GitHub Actions runner";
 
         wantedBy = [ "multi-user.target" ];
-        wants = [ "network-online.target" ];
+        wants = [ "network-online.target" ] ++ lib.optionals cfg.enableContainers [ "docker.service" ];
         after = [
           "network.target"
           "network-online.target"
-        ];
+        ]
+        ++ lib.optionals cfg.enableContainers [ "docker.service" ];
 
         environment = {
           HOME = workDir;
@@ -73,6 +83,7 @@
           ++ [
             config.nix.package
           ]
+          ++ lib.optionals cfg.enableContainers [ pkgs.docker ]
           ++ cfg.extraPackages;
 
         serviceConfig = lib.mkMerge [
@@ -330,6 +341,10 @@
             DynamicUser = false;
             Group = cfg.group;
           })
+          (lib.mkIf cfg.enableContainers {
+            SupplementaryGroups = [ "docker" ];
+            ProtectProc = lib.mkOverride 500 "default";
+          })
           cfg.serviceOverrides
         ];
       }
