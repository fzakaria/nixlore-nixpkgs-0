From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/48] nixos/wrappers: optionalAttrs for security.apparmor config set
Date: Tue, 07 Apr 2026 21:43:48 +0000
Message-ID: <507740.patch.f4225522a0d9@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/f4225522a0d9dd5e7afe87c304c5c41140eb1a05
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrappers/default.nix sets security.apparmor.includes, defined in
security/apparmor.nix.
---
 nixos/modules/security/wrappers/default.nix | 253 ++++++++++----------
 1 file changed, 130 insertions(+), 123 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 52a2711e9dff..d6bb45c23c9a 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -1,6 +1,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
@@ -260,134 +261,140 @@ in
   };
 
   ###### implementation
-  config = lib.mkIf config.security.enableWrappers {
-
-    assertions = lib.mapAttrsToList (name: opts: {
-      assertion = opts.setuid || opts.setgid -> opts.capabilities == "";
-      message = ''
-        The security.wrappers.${name} wrapper is not valid:
-            setuid/setgid and capabilities are mutually exclusive.
-      '';
-    }) wrappers;
-
-    security.wrappers =
-      let
-        mkSetuidRoot = source: {
-          setuid = true;
-          owner = "root";
-          group = "root";
-          inherit source;
-        };
-      in
+  config = lib.mkIf config.security.enableWrappers (
+    lib.mkMerge [
       {
-        # These are mount related wrappers that require the +s permission.
-        mount = mkSetuidRoot "${lib.getBin pkgs.util-linux}/bin/mount";
-        umount = mkSetuidRoot "${lib.getBin pkgs.util-linux}/bin/umount";
-      };
 
-    # Make sure our wrapperDir exports to the PATH env variable when
-    # initializing the shell
-    environment.extraInit = ''
-      # Wrappers override other bin directories.
-      export PATH="${wrapperDir}:$PATH"
-    '';
+        assertions = lib.mapAttrsToList (name: opts: {
+          assertion = opts.setuid || opts.setgid -> opts.capabilities == "";
+          message = ''
+            The security.wrappers.${name} wrapper is not valid:
+                setuid/setgid and capabilities are mutually exclusive.
+          '';
+        }) wrappers;
 
-    security.apparmor.includes = lib.mapAttrs' (
-      wrapName: wrap:
-      lib.nameValuePair "nixos/security.wrappers/${wrapName}" ''
-        include "${
-          pkgs.apparmorRulesFromClosure { name = "security.wrappers.${wrapName}"; } [
-            (securityWrapper wrap.source)
-          ]
-        }"
-        mrpx ${wrap.source},
-      ''
-    ) wrappers;
-
-    systemd.mounts = [
-      {
-        where = parentWrapperDir;
-        what = "tmpfs";
-        type = "tmpfs";
-        options = lib.concatStringsSep "," [
-          "nodev"
-          "mode=755"
-          "size=${config.security.wrapperDirSize}"
+        security.wrappers =
+          let
+            mkSetuidRoot = source: {
+              setuid = true;
+              owner = "root";
+              group = "root";
+              inherit source;
+            };
+          in
+          {
+            # These are mount related wrappers that require the +s permission.
+            mount = mkSetuidRoot "${lib.getBin pkgs.util-linux}/bin/mount";
+            umount = mkSetuidRoot "${lib.getBin pkgs.util-linux}/bin/umount";
+          };
+
+        # Make sure our wrapperDir exports to the PATH env variable when
+        # initializing the shell
+        environment.extraInit = ''
+          # Wrappers override other bin directories.
+          export PATH="${wrapperDir}:$PATH"
+        '';
+
+        systemd.mounts = [
+          {
+            where = parentWrapperDir;
+            what = "tmpfs";
+            type = "tmpfs";
+            options = lib.concatStringsSep "," [
+              "nodev"
+              "mode=755"
+              "size=${config.security.wrapperDirSize}"
+            ];
+          }
         ];
-      }
-    ];
-
-    systemd.services.suid-sgid-wrappers = {
-      description = "Create SUID/SGID Wrappers";
-      wantedBy = [ "sysinit.target" ];
-      before = [
-        "sysinit.target"
-        "shutdown.target"
-      ];
-      conflicts = [ "shutdown.target" ];
-      after = [ "systemd-sysusers.service" ];
-      unitConfig.DefaultDependencies = false;
-      unitConfig.RequiresMountsFor = [
-        "/nix/store"
-        "/run/wrappers"
-      ];
-      serviceConfig.RestrictSUIDSGID = false;
-      serviceConfig.Type = "oneshot";
-      script = ''
-        chmod 755 "${parentWrapperDir}"
-
-        # We want to place the tmpdirs for the wrappers to the parent dir.
-        wrapperDir=$(mktemp --directory --tmpdir="${parentWrapperDir}" wrappers.XXXXXXXXXX)
-        chmod a+rx "$wrapperDir"
-
-        ${lib.concatStringsSep "\n" mkWrappedPrograms}
-
-        if [ -L ${wrapperDir} ]; then
-          # Atomically replace the symlink
-          # See https://axialcorps.com/2013/07/03/atomically-replacing-files-and-directories/
-          old=$(readlink -f ${wrapperDir})
-          if [ -e "${wrapperDir}-tmp" ]; then
-            rm --force --recursive "${wrapperDir}-tmp"
-          fi
-          ln --symbolic --force --no-dereference "$wrapperDir" "${wrapperDir}-tmp"
-          mv --no-target-directory "${wrapperDir}-tmp" "${wrapperDir}"
-          rm --force --recursive "$old"
-        else
-          # For initial setup
-          ln --symbolic "$wrapperDir" "${wrapperDir}"
-        fi
-      '';
-    };
 
-    ###### wrappers consistency checks
-    system.checks = lib.singleton (
-      pkgs.runCommand "ensure-all-wrappers-paths-exist"
-        {
-          preferLocalBuild = true;
-        }
-        ''
-          # make sure we produce output
-          mkdir -p $out
-
-          echo -n "Checking that Nix store paths of all wrapped programs exist... "
-
-          declare -A wrappers
-          ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "wrappers['${n}']='${v.source}'") wrappers)}
-
-          for name in "''${!wrappers[@]}"; do
-            path="''${wrappers[$name]}"
-            if [[ "$path" =~ /nix/store ]] && [ ! -e "$path" ]; then
-              test -t 1 && echo -ne '\033[1;31m'
-              echo "FAIL"
-              echo "The path $path does not exist!"
-              echo 'Please, check the value of `security.wrappers."'$name'".source`.'
-              test -t 1 && echo -ne '\033[0m'
-              exit 1
+        systemd.services.suid-sgid-wrappers = {
+          description = "Create SUID/SGID Wrappers";
+          wantedBy = [ "sysinit.target" ];
+          before = [
+            "sysinit.target"
+            "shutdown.target"
+          ];
+          conflicts = [ "shutdown.target" ];
+          after = [ "systemd-sysusers.service" ];
+          unitConfig.DefaultDependencies = false;
+          unitConfig.RequiresMountsFor = [
+            "/nix/store"
+            "/run/wrappers"
+          ];
+          serviceConfig.RestrictSUIDSGID = false;
+          serviceConfig.Type = "oneshot";
+          script = ''
+            chmod 755 "${parentWrapperDir}"
+
+            # We want to place the tmpdirs for the wrappers to the parent dir.
+            wrapperDir=$(mktemp --directory --tmpdir="${parentWrapperDir}" wrappers.XXXXXXXXXX)
+            chmod a+rx "$wrapperDir"
+
+            ${lib.concatStringsSep "\n" mkWrappedPrograms}
+
+            if [ -L ${wrapperDir} ]; then
+              # Atomically replace the symlink
+              # See https://axialcorps.com/2013/07/03/atomically-replacing-files-and-directories/
+              old=$(readlink -f ${wrapperDir})
+              if [ -e "${wrapperDir}-tmp" ]; then
+                rm --force --recursive "${wrapperDir}-tmp"
+              fi
+              ln --symbolic --force --no-dereference "$wrapperDir" "${wrapperDir}-tmp"
+              mv --no-target-directory "${wrapperDir}-tmp" "${wrapperDir}"
+              rm --force --recursive "$old"
+            else
+              # For initial setup
+              ln --symbolic "$wrapperDir" "${wrapperDir}"
             fi
-          done
+          '';
+        };
 
-          echo "OK"
-        ''
-    );
-  };
+        ###### wrappers consistency checks
+        system.checks = lib.singleton (
+          pkgs.runCommand "ensure-all-wrappers-paths-exist"
+            {
+              preferLocalBuild = true;
+            }
+            ''
+              # make sure we produce output
+              mkdir -p $out
+
+              echo -n "Checking that Nix store paths of all wrapped programs exist... "
+
+              declare -A wrappers
+              ${lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "wrappers['${n}']='${v.source}'") wrappers)}
+
+              for name in "''${!wrappers[@]}"; do
+                path="''${wrappers[$name]}"
+                if [[ "$path" =~ /nix/store ]] && [ ! -e "$path" ]; then
+                  test -t 1 && echo -ne '\033[1;31m'
+                  echo "FAIL"
+                  echo "The path $path does not exist!"
+                  echo 'Please, check the value of `security.wrappers."'$name'".source`.'
+                  test -t 1 && echo -ne '\033[0m'
+                  exit 1
+                fi
+              done
+
+              echo "OK"
+            ''
+        );
+      }
+
+      (lib.optionalAttrs (options ? security.apparmor.includes) {
+        security.apparmor.includes = lib.mapAttrs' (
+          wrapName: wrap:
+          lib.nameValuePair "nixos/security.wrappers/${wrapName}" ''
+            include "${
+              pkgs.apparmorRulesFromClosure { name = "security.wrappers.${wrapName}"; } [
+                (securityWrapper wrap.source)
+              ]
+            }"
+            mrpx ${wrap.source},
+          ''
+        ) wrappers;
+      })
+    ]
+  );
 }
