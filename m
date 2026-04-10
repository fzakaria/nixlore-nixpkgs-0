From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/59] octavePackages.windows: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:20 +0000
Message-ID: <508480.patch.0944d738b060@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/0944d738b0607d3a07f9314a8ff48a6cfa8b7f83
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/wi/windows/package.nix            | 48 +++++++++++++++++++
 .../octave-modules/windows/default.nix        | 48 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/wi/windows/package.nix
 delete mode 100644 pkgs/development/octave-modules/windows/default.nix

diff --git a/pkgs/development/octave-modules/by-name/wi/windows/package.nix b/pkgs/development/octave-modules/by-name/wi/windows/package.nix
new file mode 100644
index 000000000000..e62f57b03d95
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/wi/windows/package.nix
@@ -0,0 +1,48 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  autoreconfHook,
+}:
+
+buildOctavePackage rec {
+  pname = "windows";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-windows";
+    tag = "release-${version}";
+    sha256 = "sha256-hr94VALlAEwpqNU7imEN63M0BdPFSu5IznhWOn/mNiQ=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  # autoreconfHook provides an autoreconfPhase that is run as a
+  # preconfigurePhase, which means it runs AFTER the source is un-tarred, and
+  # before buildOctavePackage's buildPhase re-tars it up into a format for later
+  # consumption by Octave's "pkg build" command.
+  preAutoreconf = ''
+    pushd src
+    # Upstream's bootstrap script uses wget to fetch config.guess & config.sub
+    # and has them committed to the repository. We must remove them so autoreconf
+    # actually fires for our environment.
+    rm config.*
+  '';
+  postAutoreconf = ''
+    popd
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/windows/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Provides COM interface and additional functionality on Windows";
+    platforms = lib.platforms.windows;
+  };
+}
diff --git a/pkgs/development/octave-modules/windows/default.nix b/pkgs/development/octave-modules/windows/default.nix
deleted file mode 100644
index e62f57b03d95..000000000000
--- a/pkgs/development/octave-modules/windows/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  nix-update-script,
-  autoreconfHook,
-}:
-
-buildOctavePackage rec {
-  pname = "windows";
-  version = "1.7.0";
-
-  src = fetchFromGitHub {
-    owner = "gnu-octave";
-    repo = "octave-windows";
-    tag = "release-${version}";
-    sha256 = "sha256-hr94VALlAEwpqNU7imEN63M0BdPFSu5IznhWOn/mNiQ=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
-
-  # autoreconfHook provides an autoreconfPhase that is run as a
-  # preconfigurePhase, which means it runs AFTER the source is un-tarred, and
-  # before buildOctavePackage's buildPhase re-tars it up into a format for later
-  # consumption by Octave's "pkg build" command.
-  preAutoreconf = ''
-    pushd src
-    # Upstream's bootstrap script uses wget to fetch config.guess & config.sub
-    # and has them committed to the repository. We must remove them so autoreconf
-    # actually fires for our environment.
-    rm config.*
-  '';
-  postAutoreconf = ''
-    popd
-  '';
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/windows/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Provides COM interface and additional functionality on Windows";
-    platforms = lib.platforms.windows;
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index ca675c01b759..418b73e76b2c 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      windows = callPackage ../development/octave-modules/windows { };
-
       zeromq = callPackage ../development/octave-modules/zeromq {
         inherit (pkgs) zeromq autoreconfHook;
       };
