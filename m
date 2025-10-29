From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] mpsolve: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:12:13 +0000
Message-ID: <456661.patch.59a5ee813d83@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/59a5ee813d83076f8e4a4b8b8f227f821f67ed03
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mpsolve/default.nix          | 51 -------------------
 pkgs/by-name/mp/mpsolve/package.nix           | 50 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/science/math/mpsolve/default.nix
 create mode 100644 pkgs/by-name/mp/mpsolve/package.nix

diff --git a/pkgs/applications/science/math/mpsolve/default.nix b/pkgs/applications/science/math/mpsolve/default.nix
deleted file mode 100644
index 7d314c6842a9..000000000000
--- a/pkgs/applications/science/math/mpsolve/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  bison,
-  flex,
-  gitUpdater,
-  gmp,
-  gtk3,
-  pkg-config,
-  qtbase,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mpsolve";
-  version = "3.2.2";
-
-  src = fetchFromGitHub {
-    owner = "robol";
-    repo = "MPSolve";
-    rev = "de7ebfc7afc4834a0c9f92a04be7abdf5943d446";
-    hash = "sha256-BGXvNxWUbto0yMIpEIxZ9wOYv9w0ev4OgVcniNYIKoU=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    bison
-    flex
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    gmp
-    gtk3
-    qtbase
-  ];
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = {
-    homepage = "https://numpi.dm.unipi.it/scientific-computing-libraries/mpsolve/";
-    description = "Multiprecision Polynomial Solver";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ kilianar ];
-    mainProgram = "mpsolve";
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/mp/mpsolve/package.nix b/pkgs/by-name/mp/mpsolve/package.nix
new file mode 100644
index 000000000000..26df426393cc
--- /dev/null
+++ b/pkgs/by-name/mp/mpsolve/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  bison,
+  flex,
+  gitUpdater,
+  gmp,
+  gtk3,
+  pkg-config,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mpsolve";
+  version = "3.2.2";
+
+  src = fetchFromGitHub {
+    owner = "robol";
+    repo = "MPSolve";
+    rev = "de7ebfc7afc4834a0c9f92a04be7abdf5943d446";
+    hash = "sha256-BGXvNxWUbto0yMIpEIxZ9wOYv9w0ev4OgVcniNYIKoU=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    bison
+    flex
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    gmp
+    gtk3
+    libsForQt5.qtbase
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "https://numpi.dm.unipi.it/scientific-computing-libraries/mpsolve/";
+    description = "Multiprecision Polynomial Solver";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kilianar ];
+    mainProgram = "mpsolve";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ee5969112b4..37fd34b037d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -769,8 +769,6 @@ with pkgs;
   mkShell = callPackage ../build-support/mkshell { };
   mkShellNoCC = mkShell.override { stdenv = stdenvNoCC; };
 
-  mpsolve = libsForQt5.callPackage ../applications/science/math/mpsolve { };
-
   nixBufferBuilders = import ../applications/editors/emacs/build-support/buffer.nix {
     inherit lib writeText;
     inherit (emacs.pkgs) inherit-local;
