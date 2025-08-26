From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] fetchTraefikPlugin: init
Date: Tue, 26 Aug 2025 10:15:16 +0000
Message-ID: <437073.patch.f866bd2dba57@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073/commits/f866bd2dba574113bd9619cd3766b83652c3d2d9
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This function takes in the provider, owner and plugin name, and outputs
a correctly-formatted derivation with the Traefik plugin, which can be
`symlinkJoin`ed in the `/var/lib/traefik/plugins-local` folder.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../fetchtraefikplugin/default.nix            | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/build-support/fetchtraefikplugin/default.nix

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
index 40a578061d6f..251b06e870b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -672,6 +672,8 @@ with pkgs;
 
   fetchPypiLegacy = callPackage ../build-support/fetchpypilegacy { };
 
+  fetchTraefikPlugin = callPackage ../build-support/fetchtraefikplugin { };
+
   resolveMirrorURLs =
     { url }:
     fetchurl {
