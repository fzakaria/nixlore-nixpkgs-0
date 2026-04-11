From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/29] layers.buildNpmPackage: init
Date: Sat, 11 Apr 2026 15:41:56 +0000
Message-ID: <509008.patch.2af4fc1f0147@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/2af4fc1f0147d3389d574a1d507277fa8926a6ca
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/build-npm-package/layer.nix          | 75 +++++++++++++++++++
 pkgs/build-support/package/make-package.nix   |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/build-support/node/build-npm-package/layer.nix

diff --git a/pkgs/build-support/node/build-npm-package/layer.nix b/pkgs/build-support/node/build-npm-package/layer.nix
new file mode 100644
index 000000000000..582ec6cebe87
--- /dev/null
+++ b/pkgs/build-support/node/build-npm-package/layer.nix
@@ -0,0 +1,75 @@
+/**
+  `mkPackage` layer for building NPM packages.
+*/
+{
+  lib,
+  stdenv,
+  fetchNpmDeps,
+  buildPackages,
+  nodejs,
+  cctools,
+}:
+
+let
+  # The fetcher needs the unpack related attributes
+  fetchInherited = {
+    src = null;
+    srcs = null;
+    sourceRoot = null;
+    prePatch = null;
+    patches = null;
+    postPatch = null;
+    patchFlags = null;
+  };
+in
+this: old:
+let
+  inherit (this) deps name version;
+in
+{
+  deps = {
+    inherit (deps.nodejs) fetchNpmDeps;
+    npmHooks = buildPackages.npmHooks.override {
+      inherit (deps) nodejs;
+    };
+    inherit (deps.npmHooks) npmConfigHook npmBuildHook npmInstallHook;
+  } // old.deps;
+  /**
+    Arguments for fetchNpmDeps
+  */
+  npmFetch =
+    {
+      name = "${name}-${version}-npm-deps";
+      hash = throw "Please specify npmFetch.hash in the package definition of ${name}";
+      forceEmptyCache = false;
+      forceGitDeps = false;
+      patchFlags = "";
+      postPatch = "";
+      prePatch = "";
+    }
+    // builtins.intersectAttrs fetchInherited this.setup
+    // old.npmFetch;
+  setup = old.setup or { } // {
+    inherit (deps) nodejs;
+    npmDeps = fetchNpmDeps this.npmFetch;
+    npmPruneFlags = old.setup.npmPruneFlags or this.setup.npmInstallFlags or [ ];
+    npmBuildScript = "build";
+    nativeBuildInputs =
+      old.setup.nativeBuildInputs
+      ++ [
+        deps.nodejs
+        deps.npmConfigHook
+        deps.npmBuildHook
+        deps.npmInstallHook
+        deps.nodejs.python
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools ];
+    buildInputs = old.setup.buildInputs or [ ] ++ [ deps.nodejs ];
+    strictDeps = true;
+    # Stripping takes way too long with the amount of files required by a typical Node.js project.
+    dontStrip = old.dontStrip or true;
+  };
+  meta = (old.meta or { }) // {
+    platforms = old.meta.platforms or deps.nodejs.meta.platforms;
+  };
+}
diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index 723c24023d06..647389bea80a 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -190,6 +190,8 @@ let
 
   layers.noop = _this: _old: { };
 
+  layers.buildNpmPackage = callPackage ../node/build-npm-package/layer.nix { };
+
   mkPackageWith =
     {
       # these are not overridable by the layer implementations - not suited for `deps`
