From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fossil: migrate to by-name
Date: Tue, 07 Apr 2026 20:55:57 +0000
Message-ID: <507726.patch.808e6f2629fe@nixpkgs.nixlore.dev>
In-Reply-To: <507726@nixpkgs.nixlore.dev>
References: <507726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507726/commits/808e6f2629fe01f125f57dd182a84869ae398651
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/fossil/default.nix     | 79 -------------------
 pkgs/by-name/fo/fossil/package.nix            | 78 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 3 files changed, 78 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/version-management/fossil/default.nix
 create mode 100644 pkgs/by-name/fo/fossil/package.nix

diff --git a/pkgs/applications/version-management/fossil/default.nix b/pkgs/applications/version-management/fossil/default.nix
deleted file mode 100644
index d38710a98822..000000000000
--- a/pkgs/applications/version-management/fossil/default.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  stdenv,
-  installShellFiles,
-  tcl,
-  libiconv,
-  fetchurl,
-  buildPackages,
-  zlib,
-  openssl,
-  readline,
-  withInternalSqlite ? true,
-  sqlite,
-  ed,
-  which,
-  tclPackages,
-  withJson ? true,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fossil";
-  version = "2.28";
-
-  src = fetchurl {
-    url = "https://www.fossil-scm.org/home/tarball/version-${finalAttrs.version}/fossil-${finalAttrs.version}.tar.gz";
-    hash = "sha256-y5joXR+QZAyYniRSHpD+vJjtjuPyZj2Lg6RFsVvMg9M=";
-  };
-
-  # required for build time tool `./tools/translate.c`
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    tcl
-  ];
-
-  buildInputs = [
-    zlib
-    openssl
-    readline
-    which
-    ed
-  ]
-  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv
-  ++ lib.optional (!withInternalSqlite) sqlite;
-
-  enableParallelBuilding = true;
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  configureFlags =
-    lib.optional (!withInternalSqlite) "--disable-internal-sqlite" ++ lib.optional withJson "--json";
-
-  preBuild = ''
-    export USER=nonexistent-but-specified-user
-  '';
-
-  installFlags = [ "INSTALLDIR=$(out)/bin" ];
-
-  postInstall = ''
-    installManPage fossil.1
-    installShellCompletion --cmd fossil tools/fossil-autocomplete.{bash,zsh}
-  '';
-
-  meta = {
-    description = "Simple, high-reliability, distributed software configuration management";
-    longDescription = ''
-      Fossil is a software configuration management system.  Fossil is
-      software that is designed to control and track the development of a
-      software project and to record the history of the project. There are
-      many such systems in use today. Fossil strives to distinguish itself
-      from the others by being extremely simple to setup and operate.
-    '';
-    homepage = "https://www.fossil-scm.org/";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.all;
-    mainProgram = "fossil";
-  };
-})
diff --git a/pkgs/by-name/fo/fossil/package.nix b/pkgs/by-name/fo/fossil/package.nix
new file mode 100644
index 000000000000..497264e94d93
--- /dev/null
+++ b/pkgs/by-name/fo/fossil/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  installShellFiles,
+  tcl,
+  libiconv,
+  fetchurl,
+  buildPackages,
+  zlib,
+  openssl,
+  readline,
+  withInternalSqlite ? true,
+  sqlite,
+  ed,
+  which,
+  withJson ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fossil";
+  version = "2.28";
+
+  src = fetchurl {
+    url = "https://www.fossil-scm.org/home/tarball/version-${finalAttrs.version}/fossil-${finalAttrs.version}.tar.gz";
+    hash = "sha256-y5joXR+QZAyYniRSHpD+vJjtjuPyZj2Lg6RFsVvMg9M=";
+  };
+
+  # required for build time tool `./tools/translate.c`
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    tcl
+  ];
+
+  buildInputs = [
+    zlib
+    openssl
+    readline
+    which
+    ed
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv
+  ++ lib.optional (!withInternalSqlite) sqlite;
+
+  enableParallelBuilding = true;
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  configureFlags =
+    lib.optional (!withInternalSqlite) "--disable-internal-sqlite" ++ lib.optional withJson "--json";
+
+  preBuild = ''
+    export USER=nonexistent-but-specified-user
+  '';
+
+  installFlags = [ "INSTALLDIR=$(out)/bin" ];
+
+  postInstall = ''
+    installManPage fossil.1
+    installShellCompletion --cmd fossil tools/fossil-autocomplete.{bash,zsh}
+  '';
+
+  meta = {
+    description = "Simple, high-reliability, distributed software configuration management";
+    longDescription = ''
+      Fossil is a software configuration management system.  Fossil is
+      software that is designed to control and track the development of a
+      software project and to record the history of the project. There are
+      many such systems in use today. Fossil strives to distinguish itself
+      from the others by being extremely simple to setup and operate.
+    '';
+    homepage = "https://www.fossil-scm.org/";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.all;
+    mainProgram = "fossil";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2be0f292618..a81a6c479719 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8567,10 +8567,6 @@ with pkgs;
 
   firewalld-gui = firewalld.override { withGui = true; };
 
-  fossil = callPackage ../applications/version-management/fossil {
-    sqlite = sqlite.override { enableDeserialize = true; };
-  };
-
   fvwm = fvwm2;
 
   gaucheBootstrap = callPackage ../development/interpreters/gauche/boot.nix { };
