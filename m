From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/59] octavePackages.miscellaneous: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:56 +0000
Message-ID: <508480.patch.0bb88e12fdad@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/0bb88e12fdad31bf6f10cc1881ab35f331ef2e35
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/mi/miscellaneous/package.nix      | 61 +++++++++++++++++++
 .../octave-modules/miscellaneous/default.nix  | 61 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/mi/miscellaneous/package.nix
 delete mode 100644 pkgs/development/octave-modules/miscellaneous/default.nix

diff --git a/pkgs/development/octave-modules/by-name/mi/miscellaneous/package.nix b/pkgs/development/octave-modules/by-name/mi/miscellaneous/package.nix
new file mode 100644
index 000000000000..156dbfbb40e9
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/mi/miscellaneous/package.nix
@@ -0,0 +1,61 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  # Build-time dependencies
+  ncurses, # >= 5
+  units,
+  pkg-config,
+  autoreconfHook,
+}:
+
+buildOctavePackage rec {
+  pname = "miscellaneous";
+  version = "1.3.3";
+
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-miscellaneous";
+    tag = "release-${version}";
+    sha256 = "sha256-LuqRQefT2Z73113C18YSNvd9OBSr8GFBVVRZw/ucB7k=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    ncurses
+  ];
+
+  propagatedBuildInputs = [
+    units
+  ];
+
+  # autoreconfHook provides an autoreconfPhase that is run as a
+  # preconfigurePhase, which means it runs AFTER the source is un-tarred, and
+  # before buildOctavePackage's buildPhase re-tars it up into a format for later
+  # consumption by Octave's "pkg build" command.
+  preAutoreconf = ''
+    pushd src
+  '';
+  postAutoreconf = ''
+    popd
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(.*)"
+    ];
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/miscellaneous/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Miscellaneous tools that don't fit somewhere else";
+  };
+}
diff --git a/pkgs/development/octave-modules/miscellaneous/default.nix b/pkgs/development/octave-modules/miscellaneous/default.nix
deleted file mode 100644
index 156dbfbb40e9..000000000000
--- a/pkgs/development/octave-modules/miscellaneous/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  nix-update-script,
-  # Build-time dependencies
-  ncurses, # >= 5
-  units,
-  pkg-config,
-  autoreconfHook,
-}:
-
-buildOctavePackage rec {
-  pname = "miscellaneous";
-  version = "1.3.3";
-
-  src = fetchFromGitHub {
-    owner = "gnu-octave";
-    repo = "octave-miscellaneous";
-    tag = "release-${version}";
-    sha256 = "sha256-LuqRQefT2Z73113C18YSNvd9OBSr8GFBVVRZw/ucB7k=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    ncurses
-  ];
-
-  propagatedBuildInputs = [
-    units
-  ];
-
-  # autoreconfHook provides an autoreconfPhase that is run as a
-  # preconfigurePhase, which means it runs AFTER the source is un-tarred, and
-  # before buildOctavePackage's buildPhase re-tars it up into a format for later
-  # consumption by Octave's "pkg build" command.
-  preAutoreconf = ''
-    pushd src
-  '';
-  postAutoreconf = ''
-    popd
-  '';
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "release-(.*)"
-    ];
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/miscellaneous/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Miscellaneous tools that don't fit somewhere else";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 5105d7e0d7d7..f0b3ee4dd866 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      miscellaneous = callPackage ../development/octave-modules/miscellaneous { };
-
       msh = callPackage ../development/octave-modules/msh {
         # PLACEHOLDER until ravenjoad gets dolfin packaged.
         dolfin = null;
