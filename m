From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/55] nixos/systemd: check that services actually run something
Date: Tue, 22 Jul 2025 00:26:19 +0000
Message-ID: <427277.patch.d292bc1da3ef@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/d292bc1da3ef65bc1796afb086ecc60625b3f0c5
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid the situation where a service unit file may have a [Unit] but
no valid [Service].

This warning is explicitly omitted for some services that are generated
by packages instead of by the systemd module.

Co-authored-by: Parnell Springmeyer <parnell@arista.com>
                Mel Zuser <mel.zuser@arista.com>
                Tomas Drtina <tdrtina-ext@arista.com>
---
 nixos/modules/system/boot/systemd.nix | 43 ++++++++++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 9ff16534cd92..75b77221ae36 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -26,6 +26,10 @@ let
     sliceToUnit
     ;
 
+  enabledUpstreamSystemUnits = filter (n: ! elem n cfg.suppressedSystemUnits) upstreamSystemUnits;
+
+  knownEnabledServices = [ "nix-daemon" ];
+
   upstreamSystemUnits =
     [
       # Targets.
@@ -214,6 +218,27 @@ let
     "timers.target.wants"
   ];
 
+  serviceFilesCreatedByPackages =
+    [
+      # pkgs/os-specific/linux/nfs-utils/default.nix
+      "auth-rpcgss-module"
+      "nfs-blkmap"
+      "nfs-idmapd"
+      "rpc-gssd"
+      "rpc-statd"
+      # pkgs/os-specific/linux/zfs/default.nix
+      "zfs-mount"
+      "zfs-share"
+      "zfs-zed"
+      # pkgs/tools/virtualization/google-guest-agent/default.nix
+      "google-guest-agent"
+      "google-shutdown-scripts"
+      "google-startup-scripts"
+      # here :)
+      "systemd-makefs@"
+      "systemd-mkswap@"
+    ];
+
   proxy_env = config.networking.proxy.envVars;
 
 in
@@ -512,6 +537,13 @@ in
             type = service.serviceConfig.Type or "";
             restart = service.serviceConfig.Restart or "no";
             hasDeprecated = builtins.hasAttr "StartLimitInterval" service.serviceConfig;
+            hasStartCmd = svc:
+              svc.script != ""
+              || svc.serviceConfig?ExecStart
+              || svc.serviceConfig?ExecStop;
+            templateUnit = builtins.match "^(.*@).*" name;
+            template = builtins.elemAt templateUnit 0;
+
           in
           concatLists [
             (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
@@ -521,6 +553,16 @@ in
             (optional (service.reloadIfChanged && service.reloadTriggers != [ ])
               "Service '${name}.service' has both 'reloadIfChanged' and 'reloadTriggers' set. This is probably not what you want, because 'reloadTriggers' behave the same whay as 'restartTriggers' if 'reloadIfChanged' is set."
             )
+            (optional
+              (service.enable
+                && !hasStartCmd service
+                && !(lib.elem name knownEnabledServices)
+                && !(!isNull templateUnit && cfg.services?${template} && hasStartCmd cfg.services.${template})
+                && !(lib.elem "${name}.service" enabledUpstreamSystemUnits)
+                && builtins.all (p: isNull ((builtins.match "^${name}.*") p.name)) cfg.packages
+                && !(lib.elem name serviceFilesCreatedByPackages))
+              "Service `${name}.service' is enabled and missing a `script' or one of ExecStart, ExecStop or SuccessAction."
+            )
           ]
         ) cfg.services
       )
@@ -600,7 +642,6 @@ in
               ${concatStrings (mapAttrsToList (exec: target: "ln -s ${target} $out/${exec};\n") links)}
             '';
 
-        enabledUpstreamSystemUnits = filter (n: !elem n cfg.suppressedSystemUnits) upstreamSystemUnits;
         enabledUnits = filterAttrs (n: v: !elem n cfg.suppressedSystemUnits) cfg.units;
 
       in
