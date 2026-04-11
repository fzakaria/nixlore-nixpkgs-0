From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/29] layers.fileset: init
Date: Sat, 11 Apr 2026 15:42:04 +0000
Message-ID: <509008.patch.e6c799c1179e@nixpkgs.nixlore.dev>
In-Reply-To: <509008@nixpkgs.nixlore.dev>
References: <509008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509008/commits/e6c799c1179e16449b772e2f966f07098e03d993
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a `mkPackage` layer that sources a package from a `lib.fileset`,
filling in `setup.src` via `lib.fileset.toSource`. Unlike `layers.derivation`,
this layer does not require callers to clear any prior src attributes.
---
 pkgs/build-support/package/layers/fileset.nix | 48 +++++++++++++++++++
 pkgs/build-support/package/make-package.nix   |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/build-support/package/layers/fileset.nix

diff --git a/pkgs/build-support/package/layers/fileset.nix b/pkgs/build-support/package/layers/fileset.nix
new file mode 100644
index 000000000000..59e1dfe9760d
--- /dev/null
+++ b/pkgs/build-support/package/layers/fileset.nix
@@ -0,0 +1,48 @@
+/**
+  `mkPackage` layer for sourcing a package from a `lib.fileset`.
+
+  Usage:
+
+  ```nix
+  mkPackage ({ layers, lib, stdenv, ... }: [
+    (layers.derivation { inherit stdenv; })
+    (layers.fileset {
+      root = ./.;
+      fileset = lib.fileset.unions [ ./Makefile ./src ];
+      # optional; defaults to the package name
+      name = "my-package-src";
+    })
+    (this: old: {
+      name = "my-package";
+      version = "0.1";
+      setup = old.setup or { } // {
+        # no need to set src — the fileset layer fills it in
+      };
+    })
+  ])
+  ```
+
+  Unlike `layers.derivation`, this layer does not require you to clear out any
+  derivation attributes first: it simply populates `this.setup.src` from the
+  fileset. It also validates at evaluation time that every path referenced by
+  the fileset actually exists under `root`, surfacing typos early.
+*/
+{ lib }:
+
+{
+  root,
+  fileset,
+  name ? null,
+}:
+
+this: old:
+{
+  setup = old.setup or { } // {
+    src = lib.fileset.toSource {
+      inherit root fileset;
+    };
+  }
+  // lib.optionalAttrs (name != null) {
+    name = name;
+  };
+}
diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index 81052f767578..70bb4f31767e 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -194,6 +194,8 @@ let
 
   layers.buildNpmPackage = callPackage ../node/build-npm-package/layer.nix { };
 
+  layers.fileset = import ./layers/fileset.nix { inherit lib; };
+
   mkPackageWith =
     {
       # these are not overridable by the layer implementations - not suited for `deps`
