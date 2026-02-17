From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] fetchTraefikPlugin: init
Date: Tue, 17 Feb 2026 21:30:42 +0000
Message-ID: <491513.patch.81f839290be7@nixpkgs.nixlore.dev>
In-Reply-To: <491513@nixpkgs.nixlore.dev>
References: <491513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491513/commits/81f839290be7520cf6f1d3a291e448f4d642df29
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function takes in the provider, owner and plugin name, and outputs
a correctly-formatted derivation with the Traefik plugin, which can be
`symlinkJoin`ed in the `/var/lib/traefik/plugins-local` folder.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../modules/services/web-servers/traefik.nix  | 16 +++--
 .../fetchtraefikplugin/default.nix            | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 70 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/build-support/fetchtraefikplugin/default.nix

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 21de2a2d844e..6b9c910169aa 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -407,15 +407,13 @@ in
       dynamic.files = mkIf (cfg.dynamic.settings != opt.dynamic.settings.default) {
         "custom-migrated".settings = cfg.dynamic.settings;
       };
-      static.settings =
-        mkIf (cfg.dynamic.dir != null || cfg.dynamic.file != opt.dynamic.file.default)
-          {
-            providers.file = {
-              directory = mkIf (cfg.dynamic.dir != null) cfg.dynamic.dir;
-              filename = mkIf (cfg.dynamic.file != opt.dynamic.file.default) cfg.dynamic.file;
-              watch = mkDefault true;
-            };
-          };
+      static.settings = mkIf (cfg.dynamic.dir != null || cfg.dynamic.file != opt.dynamic.file.default) {
+        providers.file = {
+          directory = mkIf (cfg.dynamic.dir != null) cfg.dynamic.dir;
+          filename = mkIf (cfg.dynamic.file != opt.dynamic.file.default) cfg.dynamic.file;
+          watch = mkDefault true;
+        };
+      };
     };
 
     systemd.services.traefik = {
diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
new file mode 100644
index 000000000000..d74a41e0ad6a
--- /dev/null
+++ b/pkgs/build-support/fetchtraefikplugin/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  fetchzip,
+  traefik,
+}:
+
+lib.makeOverridable (
+  {
+    plugin,
+    owner,
+    provider ? "github.com", # Most Traefik plugins are developed in GitHub repositories.
+
+    version,
+    hash,
+
+    pname ? plugin,
+    name ? "${pname}-${version}",
+    meta ? { },
+  }:
+  let
+    moduleName = lib.concatStringsSep "/" [
+      provider
+      owner
+      plugin
+    ];
+  in
+  fetchzip {
+    inherit
+      hash
+      name
+      ;
+
+    # Every single published Traefik plugin starts its version string with 'v'.
+    url = "https://plugins.traefik.io/public/download/${moduleName}/v${version}";
+    extension = "zip";
+    stripRoot = false;
+    postFetch = ''
+      export tmpdir=$(mktemp -d)
+      mv $out/${moduleName}@v${version}/* $out/${moduleName}@v${version}/.* $tmpdir
+      rm -rf $out/${provider}
+      mkdir -p "$out/src/${moduleName}"
+      mv -t "$out/src/${moduleName}" $tmpdir/* $tmpdir/.*
+    '';
+
+    passthru = {
+      inherit
+        moduleName
+        plugin
+        provider
+        owner
+        ;
+      _isTraefikPlugin = true;
+    };
+
+    meta = {
+      homepage = "https://plugins.traefik.io/plugins";
+      inherit (traefik.meta) platforms;
+    }
+    // meta;
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e012505a0156..8224699b027e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -686,6 +686,8 @@ with pkgs;
 
   fetchPypiLegacy = callPackage ../build-support/fetchpypilegacy { };
 
+  fetchTraefikPlugin = callPackage ../build-support/fetchtraefikplugin { };
+
   resolveMirrorURLs =
     { url }:
     fetchurl {
