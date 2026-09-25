From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] podman: 5.8.9 -> 6.1.4
Date: Fri, 25 Sep 2026 16:09:50 +0000
Message-ID: <566901.patch.ddcb09924f89@nixpkgs.nixlore.dev>
In-Reply-To: <566901@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901/commits/ddcb09924f89ecd839a037800a5b15bdcfa97c20
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix   | 259 +++++++++---------
 .../modules/virtualisation/podman/default.nix |  25 +-
 pkgs/by-name/po/podman/package.nix            |  16 +-
 3 files changed, 147 insertions(+), 153 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 4b0c59846d2c..a949639b3c67 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -9,21 +9,65 @@ let
 
   inherit (lib) literalExpression mkOption types;
 
-  oldRegistriesOptionsUsed = lib.any (x: x != [ ]) (
-    with cfg.registries;
-    [
-      search
-      insecure
-      block
-    ]
-  );
-
   toml = pkgs.formats.toml { };
+  json = pkgs.formats.json { };
+  mkOptions = file: {
+    rootless.settings = mkOption {
+      type = toml.type;
+      default = { };
+      description = "rootless ${file} configuration";
+    };
+    rootful.settings = mkOption {
+      type = toml.type;
+      default = { };
+      description = "rootful ${file} configuration";
+    };
+    settings = mkOption {
+      type = toml.type;
+      default = { };
+      description = "base ${file} configuration";
+    };
+  };
 in
 {
   meta = {
     teams = [ lib.teams.podman ];
   };
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "virtualisation"
+      "containers"
+      "containersConf"
+      "cniPlugins"
+    ] "Podman 6.0 removed support for CNI networking.")
+    (lib.mkRemovedOptionModule
+      [
+        "virtualisation"
+        "containers"
+        "registries"
+        "search"
+      ]
+      "Podman 6.0 dropped support for the deprecated V1 registry.conf format. Migrate to virtualisation.containers.registries.settings."
+    )
+    (lib.mkRemovedOptionModule
+      [
+        "virtualisation"
+        "containers"
+        "registries"
+        "insecure"
+      ]
+      "Podman 6.0 dropped support for the deprecated V1 registry.conf format. Migrate to virtualisation.containers.registries.settings."
+    )
+    (lib.mkRemovedOptionModule
+      [
+        "virtualisation"
+        "containers"
+        "registries"
+        "block"
+      ]
+      "Podman 6.0 dropped support for the deprecated V1 registry.conf format. Migrate to virtualisation.containers.registries.settings."
+    )
+  ];
 
   options.virtualisation.containers = {
 
@@ -41,90 +85,24 @@ in
       description = "Enable the OCI seccomp BPF hook";
     };
 
-    containersConf.settings = mkOption {
+    containersConf = mkOptions "containers.conf";
+    storage = mkOptions "storage.conf";
+
+    registries.settings = mkOption {
       type = toml.type;
       default = { };
-      description = "containers.conf configuration";
-    };
-
-    containersConf.cniPlugins = mkOption {
-      type = types.listOf types.package;
-      defaultText = literalExpression ''
-        [
-          pkgs.cni-plugins
-        ]
-      '';
-      example = literalExpression ''
-        [
-          pkgs.cniPlugins.dnsname
-        ]
-      '';
       description = ''
-        CNI plugins to install on the system.
-      '';
-    };
-
-    storage.settings = mkOption {
-      type = toml.type;
-      description = "storage.conf configuration";
-    };
-
-    registries = {
-      # TODO: remove those options in 26.11
-      search = mkOption {
-        visible = false;
-        type = types.listOf types.str;
-        default = [ ];
-        description = ''
-          List of repositories to search.
-
-          Deprecated, examine {option}`virtualisation.containers.registries.settings` instead.
-        '';
-      };
-
-      insecure = mkOption {
-        default = [ ];
-        visible = false;
-        type = types.listOf types.str;
-        description = ''
-          List of insecure repositories.
-
-          Deprecated, examine {option}`virtualisation.containers.registries.settings` instead.
-        '';
-      };
+        registries.conf configuration.
 
-      block = mkOption {
-        default = [ ];
-        visible = false;
-        type = types.listOf types.str;
-        description = ''
-          List of blocked repositories.
+        Examine [containers-registries.conf(5)] for more information about the format.
 
-          Deprecated, examine {option}`virtualisation.containers.registries.settings` instead.
-        '';
-      };
-
-      settings = mkOption {
-        type = toml.type;
-        default = {
-          registry = [
-            { location = "docker.io"; }
-            { location = "quay.io"; }
-          ];
-        };
-        description = ''
-          repositories.conf configuration.
-
-          Examine [containers-registries.conf(5)] for more information about the format.
-
-            [containers-registries.conf(5)]: https://github.com/containers/image/blob/main/docs/containers-registries.conf.5.md
-        '';
-      };
+          [containers-registries.conf(5)]: https://github.com/containers/image/blob/main/docs/containers-registries.conf.5.md
+      '';
     };
 
     policy = mkOption {
       default = { };
-      type = types.attrs;
+      type = json.type;
       example = literalExpression ''
         {
           default = [ { type = "insecureAcceptAnything"; } ];
@@ -144,49 +122,80 @@ in
 
   };
 
-  config = lib.mkIf cfg.enable {
-    warnings = lib.optional oldRegistriesOptionsUsed "the options virtualisation.containers.registries.search / insecure / block are deprecated. See virtualisation.containers.registries.settings instead.";
-
-    virtualisation.containers.registries.settings = lib.mkIf oldRegistriesOptionsUsed {
-      registries = {
-        block.registries = cfg.registries.block;
-        insecure.registries = cfg.registries.insecure;
-        search.registries = cfg.registries.search;
-      };
-    };
-
-    virtualisation.containers.containersConf.cniPlugins = [ pkgs.cni-plugins ];
+  config =
+    let
+      dropIn =
+        name: scope: settings:
+        let
+          path = "${name}${lib.optionalString (scope != "") ".${scope}"}.conf";
+          filename = if scope == "" then "00-nixos.conf" else "10-nixos-${scope}.conf";
+        in
+        lib.optionalAttrs (settings != { }) {
+          "containers/${path}.d/${filename}".source = toml.generate path settings;
+        };
+    in
+    lib.mkIf cfg.enable {
+      assertions =
+        let
+          attr = name: default: lib.attrByPath [ "network" name ] default cfg.containersConf.settings;
+        in
+        [
+          {
+            assertion = (attr "default_rootless_network_cmd" "pasta") == "pasta";
+            message = "Podman 6.0 only supports pasta for rootless networking.";
+          }
+          {
+            assertion = (attr "firewall_driver" "nftables") != "iptables";
+            message = "Podman 6.0 no longer supports iptables as a firewall driver. Use nftables instead.";
+          }
+          {
+            assertion = (attr "network_backend" "netavark") == "netavark";
+            message = "Podman 6.0 no longer supports network backends other than netavark.";
+          }
+        ];
+
+      warnings =
+        lib.optional (lib.hasAttrByPath [ "storage" "graphroot" ] cfg.storage.settings) ''
+          virtualisation.containers.storage.settings.storage.graphroot now applies to both rootful and rootless podman and will likely not work as intended.
+          Use virtualisation.containers.storage.{rootful,rootless}.settings.storage.graphroot instead.
+        ''
+        ++ lib.optional (lib.hasAttrByPath [ "storage" "runroot" ] cfg.storage.settings) ''
+          virtualisation.containers.storage.settings.storage.runroot now applies to both rootful and rootless podman and will likely not work as intended.
+          Use virtualisation.containers.storage.{rootful,rootless}.settings.storage.runroot instead.
+        '';
 
-    virtualisation.containers.containersConf.settings = {
-      network.cni_plugin_dirs = map (p: "${lib.getBin p}/bin") cfg.containersConf.cniPlugins;
-      engine = {
-        init_path = "${pkgs.catatonit}/bin/catatonit";
-      }
-      // lib.optionalAttrs cfg.ociSeccompBpfHook.enable {
-        hooks_dir = [ config.boot.kernelPackages.oci-seccomp-bpf-hook ];
+      virtualisation.containers = {
+        containersConf.settings = {
+          engine = lib.mkIf cfg.ociSeccompBpfHook.enable {
+            hooks_dir = [ config.boot.kernelPackages.oci-seccomp-bpf-hook ];
+          };
+          containers = {
+            default_sysctls = lib.mkDefault [ "net.ipv4.ping_group_range=0 0" ];
+          };
+        };
+        storage = {
+          settings.storage = {
+            driver = lib.mkDefault "overlay";
+            options.overlay.mountopt = lib.mkDefault "nodev";
+          };
+        };
       };
-    };
-
-    virtualisation.containers.storage.settings.storage = {
-      driver = lib.mkDefault "overlay";
-      graphroot = lib.mkDefault "/var/lib/containers/storage";
-      runroot = lib.mkDefault "/run/containers/storage";
-    };
 
-    environment.etc = {
-      "containers/containers.conf".source = toml.generate "containers.conf" cfg.containersConf.settings;
-
-      "containers/storage.conf".source = toml.generate "storage.conf" cfg.storage.settings;
-
-      "containers/registries.conf".source = toml.generate "registries.conf" cfg.registries.settings;
-
-      "containers/policy.json".source =
-        if cfg.policy != { } then
-          pkgs.writeText "policy.json" (builtins.toJSON cfg.policy)
-        else
-          "${pkgs.skopeo.policy}/default-policy.json";
+      environment.etc = lib.mkMerge [
+        (dropIn "containers" "" cfg.containersConf.settings)
+        (dropIn "containers" "rootful" cfg.containersConf.rootful.settings)
+        (dropIn "containers" "rootless" cfg.containersConf.rootless.settings)
+        (dropIn "storage" "" cfg.storage.settings)
+        (dropIn "storage" "rootful" cfg.storage.rootful.settings)
+        (dropIn "storage" "rootless" cfg.storage.rootless.settings)
+        (dropIn "registries" "" cfg.registries.settings)
+        {
+          "containers/policy.json".source =
+            if cfg.policy != { } then
+              json.generate "policy.json" cfg.policy
+            else
+              "${pkgs.skopeo.policy}/default-policy.json";
+        }
+      ];
     };
-
-  };
-
 }
diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 248d89af41b4..870295b9e52b 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -183,20 +183,7 @@ in
                 config.systemd.package # To allow systemd-based container healthchecks
               ]
               ++ lib.optional (config.boot.supportedFilesystems.zfs or false) config.boot.zfs.package;
-            extraRuntimes =
-              cfg.extraRuntimes
-              ++
-                lib.optionals
-                  (
-                    config.virtualisation.containers.containersConf.settings.network.default_rootless_network_cmd or ""
-                    == "slirp4netns"
-                  )
-                  (
-                    with pkgs;
-                    [
-                      slirp4netns
-                    ]
-                  );
+            inherit (cfg) extraRuntimes;
           };
       };
 
@@ -255,15 +242,7 @@ in
         interfaces.${network_interface}.allowedUDPPorts = lib.mkIf dns_enabled [ 53 ];
       };
 
-      virtualisation.containers = {
-        enable = true; # Enable common /etc/containers configuration
-        containersConf.settings = {
-          network = {
-            network_backend = "netavark";
-            firewall_driver = lib.mkIf config.networking.nftables.enable "nftables";
-          };
-        };
-      };
+      virtualisation.containers.enable = true;
 
       systemd.packages = [ cfg.package ];
 
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index bf72af4e7c13..985dd2ab9bae 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -26,7 +26,6 @@
   fuse-overlayfs,
   util-linuxMinimal,
   nftables,
-  iptables,
   iproute2,
   catatonit,
   gvproxy,
@@ -38,19 +37,20 @@
   writableTmpDirAsHomeHook,
   coreutils,
   runtimeShell,
+  fetchpatch,
 }:
 let
   systemdLibs' = systemdLibs.override { withCompression = true; };
 in
 buildGoModule (finalAttrs: {
   pname = "podman";
-  version = "5.8.9";
+  version = "6.1.4";
 
   src = fetchFromGitHub {
     owner = "podman-container-tools";
     repo = "podman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nIWwG5QyIent0vJtEm8zDQLbqfTZmD4oKMbf2N5r2wA=";
+    hash = "sha256-RTPxNoKRqFGDFEYHUwPbsNAAZqNfBXbetfphxrwn6eM=";
   };
 
   patches = [
@@ -60,6 +60,13 @@ buildGoModule (finalAttrs: {
 
     # we intentionally don't build and install the helper so we shouldn't display messages to users about it
     ./rm-podman-mac-helper-msg.patch
+    # Fix `podman completion` in the build sandbox
+    # https://github.com/podman-container-tools/podman/pull/29832
+    (fetchpatch {
+      name = "fix-podman-completion.patch";
+      url = "https://github.com/podman-container-tools/podman/commit/7cef788844bdaae01ca672a55698d40428644eb4.patch";
+      hash = "sha256-CAECXYRFyOF4aIc9qIZQceiz5vE/gFGyitjPI48IhYU=";
+    })
   ];
 
   vendorHash = null;
@@ -165,7 +172,6 @@ buildGoModule (finalAttrs: {
       lib.optionals stdenv.hostPlatform.isLinux [
         fuse-overlayfs
         util-linuxMinimal
-        iptables
         iproute2
         nftables
       ]
@@ -184,7 +190,7 @@ buildGoModule (finalAttrs: {
         ]
         ++ lib.optionals stdenv.hostPlatform.isLinux [
           aardvark-dns # dns
-          catatonit # added here for the pause image and also set in `containersConf` for `init_path`
+          catatonit # added here for the pause image
           netavark # networking
           passt # rootless networking
           conmon # runtime monitor
