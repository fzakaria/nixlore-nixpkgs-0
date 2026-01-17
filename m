From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/32] {bdep,bpkg}: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:31 +0000
Message-ID: <480855.patch.35a1f39f9658@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/35a1f39f9658f3d61d3b3c52a11ce29a8b31ef76
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/bd/bdep/package.nix              | 57 ++++++++++++++
 pkgs/by-name/bp/bpkg/package.nix              | 76 +++++++++++++++++++
 .../tools/build-managers/build2/bdep.nix      | 57 --------------
 .../tools/build-managers/build2/bpkg.nix      | 76 -------------------
 pkgs/top-level/all-packages.nix               |  4 -
 5 files changed, 133 insertions(+), 137 deletions(-)
 create mode 100644 pkgs/by-name/bd/bdep/package.nix
 create mode 100644 pkgs/by-name/bp/bpkg/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/build2/bdep.nix
 delete mode 100644 pkgs/development/tools/build-managers/build2/bpkg.nix

diff --git a/pkgs/by-name/bd/bdep/package.nix b/pkgs/by-name/bd/bdep/package.nix
new file mode 100644
index 000000000000..f6deb8bdd6b1
--- /dev/null
+++ b/pkgs/by-name/bd/bdep/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  build2,
+  fetchurl,
+  libbpkg,
+  libbutl,
+  libodb,
+  libodb-sqlite,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableStatic ? !enableShared,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bdep";
+  version = "0.17.0";
+
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+  src = fetchurl {
+    url = "https://pkg.cppget.org/1/alpha/build2/bdep-${version}.tar.gz";
+    hash = "sha256-+2Hl5kanxWJmOpfePAvvSBSmG3kZLQv/kYIkT4J+kaQ=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    build2
+  ];
+  buildInputs = [
+    libbpkg
+    libbutl
+    libodb
+    libodb-sqlite
+  ];
+
+  build2ConfigureFlags = [
+    "config.bin.lib=${build2.configSharedStatic enableShared enableStatic}"
+  ];
+
+  meta = {
+    description = "Build2 project dependency manager";
+    mainProgram = "bdep";
+    # https://build2.org/bdep/doc/bdep.xhtml
+    longDescription = ''
+      The build2 project dependency manager is used to manage the dependencies
+      of a project during development.
+    '';
+    homepage = "https://build2.org/";
+    changelog = "https://git.build2.org/cgit/bdep/tree/NEWS";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ r-burns ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/bp/bpkg/package.nix b/pkgs/by-name/bp/bpkg/package.nix
new file mode 100644
index 000000000000..cf550e51e09e
--- /dev/null
+++ b/pkgs/by-name/bp/bpkg/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  build2,
+  fetchurl,
+  git,
+  libbpkg,
+  libbutl,
+  libodb,
+  libodb-sqlite,
+  openssl,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableStatic ? !enableShared,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bpkg";
+  version = "0.17.0";
+
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "https://pkg.cppget.org/1/alpha/build2/bpkg-${version}.tar.gz";
+    hash = "sha256-Yw6wvTqO+VfCo91B2BUT0A8OIN0MVhGK1USYM7hgGMs=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    build2
+  ];
+  buildInputs = [
+    build2
+    libbpkg
+    libbutl
+    libodb
+    libodb-sqlite
+  ];
+  nativeCheckInputs = [
+    git
+    openssl
+  ];
+
+  doCheck = true;
+
+  # Failing test
+  postPatch = ''
+    rm tests/rep-create.testscript
+  '';
+
+  build2ConfigureFlags = [
+    "config.bin.lib=${build2.configSharedStatic enableShared enableStatic}"
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    install_name_tool -add_rpath '${lib.getLib build2}/lib' "''${!outputBin}/bin/bpkg"
+  '';
+
+  meta = {
+    description = "Build2 package dependency manager";
+    mainProgram = "bpkg";
+    # https://build2.org/bpkg/doc/bpkg.xhtml
+    longDescription = ''
+      The build2 package dependency manager is used to manipulate build
+      configurations, packages, and repositories.
+    '';
+    homepage = "https://build2.org/";
+    changelog = "https://git.build2.org/cgit/bpkg/tree/NEWS";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ r-burns ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/build-managers/build2/bdep.nix b/pkgs/development/tools/build-managers/build2/bdep.nix
deleted file mode 100644
index f6deb8bdd6b1..000000000000
--- a/pkgs/development/tools/build-managers/build2/bdep.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  build2,
-  fetchurl,
-  libbpkg,
-  libbutl,
-  libodb,
-  libodb-sqlite,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  enableStatic ? !enableShared,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bdep";
-  version = "0.17.0";
-
-  outputs = [
-    "out"
-    "doc"
-    "man"
-  ];
-  src = fetchurl {
-    url = "https://pkg.cppget.org/1/alpha/build2/bdep-${version}.tar.gz";
-    hash = "sha256-+2Hl5kanxWJmOpfePAvvSBSmG3kZLQv/kYIkT4J+kaQ=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    build2
-  ];
-  buildInputs = [
-    libbpkg
-    libbutl
-    libodb
-    libodb-sqlite
-  ];
-
-  build2ConfigureFlags = [
-    "config.bin.lib=${build2.configSharedStatic enableShared enableStatic}"
-  ];
-
-  meta = {
-    description = "Build2 project dependency manager";
-    mainProgram = "bdep";
-    # https://build2.org/bdep/doc/bdep.xhtml
-    longDescription = ''
-      The build2 project dependency manager is used to manage the dependencies
-      of a project during development.
-    '';
-    homepage = "https://build2.org/";
-    changelog = "https://git.build2.org/cgit/bdep/tree/NEWS";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ r-burns ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/tools/build-managers/build2/bpkg.nix b/pkgs/development/tools/build-managers/build2/bpkg.nix
deleted file mode 100644
index cf550e51e09e..000000000000
--- a/pkgs/development/tools/build-managers/build2/bpkg.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  build2,
-  fetchurl,
-  git,
-  libbpkg,
-  libbutl,
-  libodb,
-  libodb-sqlite,
-  openssl,
-  enableShared ? !stdenv.hostPlatform.isStatic,
-  enableStatic ? !enableShared,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bpkg";
-  version = "0.17.0";
-
-  outputs = [
-    "out"
-    "doc"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://pkg.cppget.org/1/alpha/build2/bpkg-${version}.tar.gz";
-    hash = "sha256-Yw6wvTqO+VfCo91B2BUT0A8OIN0MVhGK1USYM7hgGMs=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    build2
-  ];
-  buildInputs = [
-    build2
-    libbpkg
-    libbutl
-    libodb
-    libodb-sqlite
-  ];
-  nativeCheckInputs = [
-    git
-    openssl
-  ];
-
-  doCheck = true;
-
-  # Failing test
-  postPatch = ''
-    rm tests/rep-create.testscript
-  '';
-
-  build2ConfigureFlags = [
-    "config.bin.lib=${build2.configSharedStatic enableShared enableStatic}"
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool -add_rpath '${lib.getLib build2}/lib' "''${!outputBin}/bin/bpkg"
-  '';
-
-  meta = {
-    description = "Build2 package dependency manager";
-    mainProgram = "bpkg";
-    # https://build2.org/bpkg/doc/bpkg.xhtml
-    longDescription = ''
-      The build2 package dependency manager is used to manipulate build
-      configurations, packages, and repositories.
-    '';
-    homepage = "https://build2.org/";
-    changelog = "https://git.build2.org/cgit/bpkg/tree/NEWS";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ r-burns ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85265ba6cb1b..1e57e7fac63e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5940,10 +5940,6 @@ with pkgs;
     inherit (darwin) DarwinTools;
   };
 
-  bdep = callPackage ../development/tools/build-managers/build2/bdep.nix { };
-
-  bpkg = callPackage ../development/tools/build-managers/build2/bpkg.nix { };
-
   buildkite-test-collector-rust =
     callPackage ../development/tools/continuous-integration/buildkite-test-collector-rust
       {
