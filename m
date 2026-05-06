From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/38] nixos/systemd: check that services actually run something
Date: Wed, 06 May 2026 22:22:29 +0000
Message-ID: <517462.patch.a985774f78a0@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/a985774f78a0cbe5be2ee22b73fd140f93a22dbd
X-GitHub-Login: riz0id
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
 nixos/modules/system/boot/systemd.nix | 47 ++++++++++++++++++++++++++-
 1 file changed, 46 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 4b7bb1271392..539b980f062f 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -27,6 +27,10 @@ let
     settingsToSections
     ;
 
+  enabledUpstreamSystemUnits = filter (n: ! elem n cfg.suppressedSystemUnits) upstreamSystemUnits;
+
+  knownEnabledServices = [ "nix-daemon" "nix-daemon@" ];
+
   upstreamSystemUnits = [
     # Targets.
     "basic.target"
@@ -231,6 +235,31 @@ let
     "factory-reset.target.wants"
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
+      # pkgs/by-name/ut/util-linux/package.nix
+      "lastlog2-import"
+      # pkgs/by-name/xf/xfsprogs/package.nix
+      "xfs_scrub_all"
+      # here :)
+      "systemd-makefs@"
+      "systemd-mkswap@"
+    ];
+
   proxy_env = config.networking.proxy.envVars;
 
   json = pkgs.formats.json { };
@@ -530,6 +559,13 @@ in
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
@@ -539,6 +575,16 @@ in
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
@@ -623,7 +669,6 @@ in
               ${concatStrings (mapAttrsToList (exec: target: "ln -s ${target} $out/${exec};\n") links)}
             '';
 
-        enabledUpstreamSystemUnits = filter (n: !elem n cfg.suppressedSystemUnits) upstreamSystemUnits;
         enabledUnits = removeAttrs cfg.units cfg.suppressedSystemUnits;
 
       in
