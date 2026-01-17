From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] libbutl: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:32 +0000
Message-ID: <480855.patch.a13abea6b6b7@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/a13abea6b6b79c8e8770914d04452d9b0771cd3e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/li/libbutl/install-h-files.patch | 22 ++++++
 pkgs/by-name/li/libbutl/package.nix           | 70 +++++++++++++++++++
 .../development/libraries/libbutl/default.nix | 69 ------------------
 .../libraries/libbutl/install-h-files.patch   | 22 ------
 pkgs/top-level/all-packages.nix               |  6 --
 5 files changed, 92 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/li/libbutl/install-h-files.patch
 create mode 100644 pkgs/by-name/li/libbutl/package.nix
 delete mode 100644 pkgs/development/libraries/libbutl/default.nix
 delete mode 100644 pkgs/development/libraries/libbutl/install-h-files.patch

diff --git a/pkgs/by-name/li/libbutl/install-h-files.patch b/pkgs/by-name/li/libbutl/install-h-files.patch
new file mode 100644
index 000000000000..02086ad36f5a
--- /dev/null
+++ b/pkgs/by-name/li/libbutl/install-h-files.patch
@@ -0,0 +1,22 @@
+diff --git a/libbutl/buildfile b/libbutl/buildfile
+index ba4ad96..f5356a1 100644
+--- a/libbutl/buildfile
++++ b/libbutl/buildfile
+@@ -1,7 +1,7 @@
+ # file      : libbutl/buildfile
+ # license   : MIT; see accompanying LICENSE file
+ 
+-lib{butl}: {hxx ixx txx cxx}{** -uuid-* +uuid-io         \
++lib{butl}: {h hxx ixx txx cxx}{** -uuid-* +uuid-io       \
+                                 -win32-utility           \
+                                 -mingw-*                 \
+                                 -version                 \
+@@ -154,7 +154,7 @@ else
+ # Install into the libbutl/ subdirectory of, say, /usr/include/
+ # recreating subdirectories.
+ #
+-{hxx ixx txx}{*}:
++{h hxx ixx txx}{*}:
+ {
+   install         = include/libbutl/
+   install.subdirs = true
diff --git a/pkgs/by-name/li/libbutl/package.nix b/pkgs/by-name/li/libbutl/package.nix
new file mode 100644
index 000000000000..5996967cef24
--- /dev/null
+++ b/pkgs/by-name/li/libbutl/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  # Dependency of build2, so we must break cycle for this
+  build2-bootstrap,
+  darwin,
+  fetchurl,
+  libuuid,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableStatic ? !enableShared,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libbutl";
+  version = "0.17.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  src = fetchurl {
+    url = "https://pkg.cppget.org/1/alpha/build2/libbutl-${version}.tar.gz";
+    hash = "sha256-sFqaEf6s2rF1YcZjw5J6oY5ol5PbO9vy6NseKjrvTvs=";
+  };
+
+  nativeBuildInputs = [
+    build2-bootstrap
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.DarwinTools
+  ];
+
+  patches = [
+    # Install missing .h files needed by dependers
+    # https://github.com/build2/libbutl/issues/5
+    ./install-h-files.patch
+  ];
+
+  strictDeps = true;
+
+  # Should be true for anything built with build2,
+  # but especially important when bootstrapping
+  disallowedReferences = [ build2-bootstrap ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace libbutl/uuid-linux.cxx \
+      --replace '"libuuid.so' '"${lib.getLib libuuid}/lib/libuuid.so'
+  '';
+
+  build2ConfigureFlags = [
+    "config.bin.lib=${build2-bootstrap.configSharedStatic enableShared enableStatic}"
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "build2 utility library";
+    longDescription = ''
+      This library is a collection of utilities that are used throughout the
+      build2 toolchain.
+    '';
+    homepage = "https://build2.org/";
+    changelog = "https://git.build2.org/cgit/libbutl/log";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ r-burns ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/libbutl/default.nix b/pkgs/development/libraries/libbutl/default.nix
deleted file mode 100644
index c653d43ea45c..000000000000
--- a/pkgs/development/libraries/libbutl/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  build2,
-  DarwinTools,
-  fetchurl,
-  libuuid,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  enableStatic ? !enableShared,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libbutl";
-  version = "0.17.0";
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-  ];
-
-  src = fetchurl {
-    url = "https://pkg.cppget.org/1/alpha/build2/libbutl-${version}.tar.gz";
-    hash = "sha256-sFqaEf6s2rF1YcZjw5J6oY5ol5PbO9vy6NseKjrvTvs=";
-  };
-
-  nativeBuildInputs = [
-    build2
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    DarwinTools
-  ];
-
-  patches = [
-    # Install missing .h files needed by dependers
-    # https://github.com/build2/libbutl/issues/5
-    ./install-h-files.patch
-  ];
-
-  strictDeps = true;
-
-  # Should be true for anything built with build2,
-  # but especially important when bootstrapping
-  disallowedReferences = [ build2 ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace libbutl/uuid-linux.cxx \
-      --replace '"libuuid.so' '"${lib.getLib libuuid}/lib/libuuid.so'
-  '';
-
-  build2ConfigureFlags = [
-    "config.bin.lib=${build2.configSharedStatic enableShared enableStatic}"
-  ];
-
-  doCheck = true;
-
-  meta = {
-    description = "build2 utility library";
-    longDescription = ''
-      This library is a collection of utilities that are used throughout the
-      build2 toolchain.
-    '';
-    homepage = "https://build2.org/";
-    changelog = "https://git.build2.org/cgit/libbutl/log";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ r-burns ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/libraries/libbutl/install-h-files.patch b/pkgs/development/libraries/libbutl/install-h-files.patch
deleted file mode 100644
index 02086ad36f5a..000000000000
--- a/pkgs/development/libraries/libbutl/install-h-files.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/libbutl/buildfile b/libbutl/buildfile
-index ba4ad96..f5356a1 100644
---- a/libbutl/buildfile
-+++ b/libbutl/buildfile
-@@ -1,7 +1,7 @@
- # file      : libbutl/buildfile
- # license   : MIT; see accompanying LICENSE file
- 
--lib{butl}: {hxx ixx txx cxx}{** -uuid-* +uuid-io         \
-+lib{butl}: {h hxx ixx txx cxx}{** -uuid-* +uuid-io       \
-                                 -win32-utility           \
-                                 -mingw-*                 \
-                                 -version                 \
-@@ -154,7 +154,7 @@ else
- # Install into the libbutl/ subdirectory of, say, /usr/include/
- # recreating subdirectories.
- #
--{hxx ixx txx}{*}:
-+{h hxx ixx txx}{*}:
- {
-   install         = include/libbutl/
-   install.subdirs = true
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e57e7fac63e..8f8b8a381483 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5934,12 +5934,6 @@ with pkgs;
 
   black-macchiato = with python3Packages; toPythonApplication black-macchiato;
 
-  # Dependency of build2, must also break cycle for this
-  libbutl = callPackage ../development/libraries/libbutl {
-    build2 = build2.bootstrap;
-    inherit (darwin) DarwinTools;
-  };
-
   buildkite-test-collector-rust =
     callPackage ../development/tools/continuous-integration/buildkite-test-collector-rust
       {
