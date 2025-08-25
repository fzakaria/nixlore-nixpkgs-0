From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchTraefikPlugin: init
Date: Mon, 25 Aug 2025 15:39:23 +0000
Message-ID: <436805.patch.eb03b576749c@nixpkgs.nixlore.dev>
In-Reply-To: <436805@nixpkgs.nixlore.dev>
References: <436805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436805/commits/eb03b576749c0560458a6f3e4e76715699406e04
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function takes in the provider, owner and plugin name, and outputs
a correctly-formatted derivation with the Traefik plugin, which can be
`symlinkJoin`ed in the `/var/lib/traefik/plugins-local` folder.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../fetchtraefikplugin/default.nix            | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/build-support/fetchtraefikplugin/default.nix

diff --git a/pkgs/build-support/fetchtraefikplugin/default.nix b/pkgs/build-support/fetchtraefikplugin/default.nix
new file mode 100644
index 000000000000..4dd05a01038c
--- /dev/null
+++ b/pkgs/build-support/fetchtraefikplugin/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchzip,
+  traefik,
+}:
+
+lib.extendMkDerivation {
+  constructDrv = fetchzip;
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
+    }:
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
+      url = "https://plugins.traefik.io/public/download/${moduleName}/${version}";
+      postFetch = ''
+        export tmpdir=$(mktemp -d)
+        mv -R * .* $tmpdir
+        mkdir -p $out/src/${moduleName}
+        mv -R $tmpdir/* $tmpdir/.* $out/src/${moduleName}
+      '';
+
+      passthru = {
+        inherit
+          moduleName
+          plugin
+          provider
+          owner
+          ;
+      };
+
+      meta = {
+        homepage = "https://plugins.traefik.io/plugins";
+        inherit (traefik) platforms;
+      }
+      // meta;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04521e6c4eab..bbafa326a445 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -707,6 +707,8 @@ with pkgs;
 
   fetchPypiLegacy = callPackage ../build-support/fetchpypilegacy { };
 
+  fetchTraefikPlugin = callPackage ../build-support/fetchtraefikplugin { };
+
   resolveMirrorURLs =
     { url }:
     fetchurl {
