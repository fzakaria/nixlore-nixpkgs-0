From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/59] octavePackages.audio: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:23 +0000
Message-ID: <508480.patch.e586821526ca@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/e586821526ca470a5e463e44cc2f5a641ff42bae
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../octave-modules/audio/default.nix          | 59 -------------------
 .../by-name/au/audio/package.nix              | 59 +++++++++++++++++++
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 59 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/development/octave-modules/audio/default.nix
 create mode 100644 pkgs/development/octave-modules/by-name/au/audio/package.nix

diff --git a/pkgs/development/octave-modules/audio/default.nix b/pkgs/development/octave-modules/audio/default.nix
deleted file mode 100644
index 75176e0c00f2..000000000000
--- a/pkgs/development/octave-modules/audio/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  nix-update-script,
-  jack2,
-  alsa-lib,
-  rtmidi,
-  pkg-config,
-  autoreconfHook,
-}:
-
-buildOctavePackage rec {
-  pname = "audio";
-  version = "2.0.11";
-
-  src = fetchFromGitHub {
-    owner = "gnu-octave";
-    repo = "octave-audio";
-    tag = "release-${version}";
-    sha256 = "sha256-Qy9It6IiLJTvTlet3L/EP7qL58U0AUKHilmSKa2nATU=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-  ];
-
-  propagatedBuildInputs = [
-    jack2
-    alsa-lib
-    rtmidi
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
-    homepage = "https://gnu-octave.github.io/packages/audio/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Audio and MIDI Toolbox for GNU Octave";
-    platforms = lib.platforms.linux; # Because of run-time dependency on jack2 and alsa-lib
-  };
-}
diff --git a/pkgs/development/octave-modules/by-name/au/audio/package.nix b/pkgs/development/octave-modules/by-name/au/audio/package.nix
new file mode 100644
index 000000000000..75176e0c00f2
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/au/audio/package.nix
@@ -0,0 +1,59 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  jack2,
+  alsa-lib,
+  rtmidi,
+  pkg-config,
+  autoreconfHook,
+}:
+
+buildOctavePackage rec {
+  pname = "audio";
+  version = "2.0.11";
+
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-audio";
+    tag = "release-${version}";
+    sha256 = "sha256-Qy9It6IiLJTvTlet3L/EP7qL58U0AUKHilmSKa2nATU=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+  ];
+
+  propagatedBuildInputs = [
+    jack2
+    alsa-lib
+    rtmidi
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
+    homepage = "https://gnu-octave.github.io/packages/audio/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Audio and MIDI Toolbox for GNU Octave";
+    platforms = lib.platforms.linux; # Because of run-time dependency on jack2 and alsa-lib
+  };
+}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 45c147371616..b0889806401b 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) arduino-core-unwrapped;
       };
 
-      audio = callPackage ../development/octave-modules/audio { };
-
       bim = callPackage ../development/octave-modules/bim { };
 
       bsltl = callPackage ../development/octave-modules/bsltl { };
