From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/alloy: add checkConfig option
Date: Sat, 21 Nov 2026 11:27:02 +0000
Message-ID: <591247.patch.bf033066fef3@nixpkgs.nixlore.dev>
In-Reply-To: <591247@nixpkgs.nixlore.dev>
References: <591247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591247/commits/bf033066fef30cc67033f92ec7d98a9ede2ada72
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run `alloy validate` on the configuration as a system check. It catches
syntax errors, unknown components and component names declared in more
than one file at build time, instead of as a failed (re)load at runtime.

It covers the `alloy/*.alloy` entries in `environment.etc` when
`configPath` is `/etc/alloy`, and a `configPath` in the Nix store.
`sys.env` and `local.file` are not resolved, so secrets are not needed
at build time.
---
 nixos/modules/services/monitoring/alloy.nix | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/nixos/modules/services/monitoring/alloy.nix b/nixos/modules/services/monitoring/alloy.nix
index e9d850b85a27..a1b7f8b43362 100644
--- a/nixos/modules/services/monitoring/alloy.nix
+++ b/nixos/modules/services/monitoring/alloy.nix
@@ -6,6 +6,46 @@
 }:
 let
   cfg = config.services.alloy;
+
+  # Alloy only reads the top level of its config directory.
+  etcFiles = lib.filterAttrs (
+    n: v:
+    v.enable
+    && lib.hasPrefix "alloy/" n
+    && lib.hasSuffix ".alloy" n
+    && !lib.hasInfix "/" (lib.removePrefix "alloy/" n)
+  ) config.environment.etc;
+
+  etcConfigDir = pkgs.linkFarm "alloy-config" (
+    lib.mapAttrsToList (n: v: {
+      name = lib.removePrefix "alloy/" n;
+      path = v.source;
+    }) etcFiles
+  );
+
+  configPathString = toString cfg.configPath;
+
+  # What the check can see at build time. Anything outside the store
+  # other than the default /etc/alloy is skipped.
+  checkSource =
+    if configPathString == "/etc/alloy" then
+      etcConfigDir
+    else if
+      builtins.isPath cfg.configPath || lib.hasPrefix "${builtins.storeDir}/" configPathString
+    then
+      cfg.configPath
+    else
+      null;
+
+  checkedConfig =
+    pkgs.runCommand "alloy-config-checked"
+      {
+        nativeBuildInputs = [ cfg.package ];
+      }
+      ''
+        alloy validate ${checkSource}
+        touch $out
+      '';
 in
 {
   meta = {
@@ -48,6 +88,28 @@ in
       '';
     };
 
+    checkConfig = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Check the configuration with {command}`alloy validate` when
+        building the system. This catches syntax errors, unknown
+        components and component names declared more than once across
+        files, which would otherwise only show up as a failed reload at
+        runtime.
+
+        Covers the `alloy/*.alloy` files in {option}`environment.etc`
+        when {option}`configPath` is `/etc/alloy`, and a
+        {option}`configPath` in the Nix store. Other paths are not
+        checked.
+
+        When cross compiling, the check runs {option}`package` built
+        for the build platform. This does not work for a package changed
+        with `override` or `overrideAttrs`, so disable the check in that
+        case.
+      '';
+    };
+
     environmentFile = lib.mkOption {
       type = with lib.types; nullOr path;
       default = null;
@@ -73,6 +135,8 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    system.checks = lib.optional (cfg.checkConfig && checkSource != null) checkedConfig;
+
     systemd.services.alloy = {
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
