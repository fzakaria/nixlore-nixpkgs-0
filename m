From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] fetchTraefikPlugin: init
Date: Mon, 16 Feb 2026 10:01:38 +0000
Message-ID: <490985.patch.9db26570d9e4@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985/commits/9db26570d9e4e9c01b01547e91740bf9fd747a4f
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function takes in the provider, owner and plugin name, and outputs
a correctly-formatted derivation with the Traefik plugin, which can be
`symlinkJoin`ed in the `/var/lib/traefik/plugins-local` folder.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../modules/services/web-servers/traefik.nix  | 17 ++--
 .../fetchtraefikplugin/default.nix            | 87 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 96 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/build-support/fetchtraefikplugin/default.nix

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 2ce1cb3b2983..c8005fff855d 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -418,16 +418,13 @@ in
       routing.files = mkIf (!(isDefault "install.file")) {
         "custom-migrated".settings = cfg.routing.settings;
       };
-      install.settings =
-        mkIf (!(isDefault "routing.dir") || !(isDefault "routing.file")) mkIf
-          (cfg.routing.dir != null || !(isDefault "routing.file"))
-          {
-            providers.file = {
-              directory = mkIf (!(isDefault "routing.dir")) cfg.routing.dir;
-              filename = mkIf (!(isDefault "routing.file")) cfg.routing.file;
-              watch = mkDefault true;
-            };
-          };
+      install.settings = mkIf (cfg.routing.dir != null || !(isDefault "routing.file")) {
+        providers.file = {
+          directory = mkIf (cfg.routing.dir != null) cfg.routing.dir;
+          filename = mkIf (!(isDefault "routing.file")) cfg.routing.file;
+          watch = mkDefault true;
+        };
+      };
     };
 
     systemd.services.traefik = {
diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
new file mode 100644
index 000000000000..e29c89d2c0af
--- /dev/null
+++ b/pkgs/build-support/fetchtraefikplugin/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  fetchzip,
+  traefik,
+}:
+
+lib.extendMkDerivation {
+  constructDrv = fetchzip;
+  excludeDrvArgNames = [
+    "plugin"
+    "owner"
+    "provider"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      plugin,
+      owner,
+      provider ? "github.com", # Most Traefik plugins are developed in GitHub repositories.
+
+      version,
+      hash,
+
+      pname ? plugin,
+      name ? "${pname}-${version}",
+      meta ? { },
+
+      __structuredAttrs ? true,
+      strictDeps ? true,
+
+      derivationArgs ? { },
+      ...
+    }:
+
+    let
+      moduleName = lib.concatStringsSep "/" [
+        provider
+        owner
+        plugin
+      ];
+    in
+    {
+      inherit
+        hash
+        name
+        ;
+
+      # Every single published Traefik plugin starts its version string with 'v'.
+      url = "https://plugins.traefik.io/public/download/${moduleName}/v${version}";
+      extension = "zip";
+      stripRoot = false;
+
+      postFetch = ''
+        export tmpdir=$(mktemp -d)
+        mv $out/${moduleName}@v${version}/* $out/${moduleName}@v${version}/.* $tmpdir
+        rm -rf $out/${provider}
+        mkdir -p "$out/src/${moduleName}"
+        mv -t "$out/src/${moduleName}" $tmpdir/* $tmpdir/.*
+      '';
+
+      passthru = {
+        inherit
+          moduleName
+          plugin
+          provider
+          owner
+          ;
+        _isTraefikPlugin = true;
+      };
+
+      meta = {
+        homepage = "https://plugins.traefik.io/plugins";
+        inherit (traefik.meta) platforms;
+      }
+      // meta;
+      derivationArgs = derivationArgs // {
+        inherit
+          plugin
+          owner
+          provider
+          __structuredAttrs
+          strictDeps
+          ;
+      };
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a7416ead8f4..b809aac451ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -669,6 +669,8 @@ with pkgs;
 
   fetchPypiLegacy = callPackage ../build-support/fetchpypilegacy { };
 
+  fetchTraefikPlugin = callPackage ../build-support/fetchtraefikplugin { };
+
   resolveMirrorURLs =
     { url }:
     fetchurl {
