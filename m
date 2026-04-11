From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diagrams-builder: migrate to by-name
Date: Sat, 11 Apr 2026 21:00:35 +0000
Message-ID: <509086.patch.e2be2df67c58@nixpkgs.nixlore.dev>
In-Reply-To: <509086@nixpkgs.nixlore.dev>
References: <509086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509086/commits/e2be2df67c585867bfa732fbce967a491bbe54f9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diagrams-builder/package.nix  | 64 +++++++++++++++++++
 .../graphics/diagrams-builder/default.nix     | 63 ------------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 64 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/di/diagrams-builder/package.nix
 delete mode 100644 pkgs/tools/graphics/diagrams-builder/default.nix

diff --git a/pkgs/by-name/di/diagrams-builder/package.nix b/pkgs/by-name/di/diagrams-builder/package.nix
new file mode 100644
index 000000000000..3c123c700ee6
--- /dev/null
+++ b/pkgs/by-name/di/diagrams-builder/package.nix
@@ -0,0 +1,64 @@
+/*
+  If a user needs access to more haskell packages for building their
+  diagrams, they simply have to pass these packages through the
+  extraPackages function, as follows:
+
+  ~~~
+  diagrams-builder.override {
+    extraPackages = self: [ self.myHaskellPackage ];
+  }
+  ­~~~
+*/
+
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  haskellPackages,
+  extraPackages ? (self: [ ]),
+}:
+
+let
+
+  # Used same technique as for the yiCustom package.
+  wrappedGhc = ghcWithPackages (self: [ diagrams-builder ] ++ extraPackages self);
+  ghc = lib.getExe' wrappedGhc "ghc";
+
+  inherit (haskellPackages) ghcWithPackages diagrams-builder;
+
+  exeWrapper =
+    backend:
+    let
+      exe = "${diagrams-builder}/bin/diagrams-builder-${backend}";
+    in
+    ''
+      test ! -x "${exe}" || \
+      makeWrapper "${exe}" \
+      "$out/bin/diagrams-builder-${backend}" \
+        --set NIX_GHC ${ghc} \
+        --set NIX_GHC_LIBDIR "$(${ghc} --print-libdir)"
+    '';
+
+  # Needs to match executable, suffix, not flag name
+  allBackends = [
+    "svg"
+    "ps"
+    "cairo"
+    "rasterific"
+    "pgf"
+  ];
+
+in
+
+stdenv.mkDerivation {
+  pname = "diagrams-builder";
+  inherit (diagrams-builder) version;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildCommand = lib.concatStringsSep "\n" (map exeWrapper allBackends);
+
+  # Will be faster to build the wrapper locally then to fetch it from a binary cache.
+  preferLocalBuild = true;
+  meta = diagrams-builder.meta;
+}
diff --git a/pkgs/tools/graphics/diagrams-builder/default.nix b/pkgs/tools/graphics/diagrams-builder/default.nix
deleted file mode 100644
index 85a540fc3251..000000000000
--- a/pkgs/tools/graphics/diagrams-builder/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-/*
-  If a user needs access to more haskell packages for building their
-  diagrams, they simply have to pass these packages through the
-  extraPackages function, as follows:
-
-  ~~~
-  diagrams-builder.override {
-    extraPackages = self: [ self.myHaskellPackage ];
-  }
-  ­~~~
-*/
-
-{
-  lib,
-  stdenv,
-  ghcWithPackages,
-  makeWrapper,
-  diagrams-builder,
-  extraPackages ? (self: [ ]),
-}:
-
-let
-
-  # Used same technique as for the yiCustom package.
-  wrappedGhc = ghcWithPackages (self: [ diagrams-builder ] ++ extraPackages self);
-  ghc = lib.getExe' wrappedGhc "ghc";
-
-  exeWrapper =
-    backend:
-    let
-      exe = "${diagrams-builder}/bin/diagrams-builder-${backend}";
-    in
-    ''
-      test ! -x "${exe}" || \
-      makeWrapper "${exe}" \
-      "$out/bin/diagrams-builder-${backend}" \
-        --set NIX_GHC ${ghc} \
-        --set NIX_GHC_LIBDIR "$(${ghc} --print-libdir)"
-    '';
-
-  # Needs to match executable, suffix, not flag name
-  allBackends = [
-    "svg"
-    "ps"
-    "cairo"
-    "rasterific"
-    "pgf"
-  ];
-
-in
-
-stdenv.mkDerivation {
-  pname = "diagrams-builder";
-  inherit (diagrams-builder) version;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildCommand = lib.concatStringsSep "\n" (map exeWrapper allBackends);
-
-  # Will be faster to build the wrapper locally then to fetch it from a binary cache.
-  preferLocalBuild = true;
-  meta = diagrams-builder.meta;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79f255ec1773..6b466bd696c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1505,10 +1505,6 @@ with pkgs;
 
   datasette = with python3Packages; toPythonApplication datasette;
 
-  diagrams-builder = callPackage ../tools/graphics/diagrams-builder {
-    inherit (haskellPackages) ghcWithPackages diagrams-builder;
-  };
-
   discourse = callPackage ../servers/web-apps/discourse { };
 
   discourseAllPlugins = discourse.override {
