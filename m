From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] isle-portable: Add wrapper
Date: Wed, 04 Feb 2026 03:05:50 +0000
Message-ID: <486810.patch.dc0a892a4574@nixpkgs.nixlore.dev>
In-Reply-To: <486810@nixpkgs.nixlore.dev>
References: <486810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486810/commits/dc0a892a457432d00e89741ab7134ac98c11abaf
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isle-portable/package.nix |  10 +-
 pkgs/by-name/is/isle-portable/wrapper.nix | 111 ++++++++++++++++++++++
 2 files changed, 120 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isle-portable/wrapper.nix

diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index 51c69d39f8f2..afdc884b6c20 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -2,10 +2,12 @@
   lib,
   fetchFromGitHub,
   stdenv,
+  callPackage,
   unstableGitUpdater,
 
   # Native Build Inputs
   cmake,
+  ninja,
   python3,
   pkg-config,
 
@@ -58,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    ninja
     qt6.wrapQtAppsHook
     python3
     pkg-config
@@ -91,7 +94,12 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "ISLE_EMSCRIPTEN_HOST" emscriptenHost)
   ];
 
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  passthru = {
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+    wrapped = callPackage ./wrapper.nix {
+      isle-portable-unwrapped = finalAttrs.finalPackage;
+    };
+  };
 
   meta = {
     description = "Portable decompilation of Lego Island";
diff --git a/pkgs/by-name/is/isle-portable/wrapper.nix b/pkgs/by-name/is/isle-portable/wrapper.nix
new file mode 100644
index 000000000000..cf08953c969b
--- /dev/null
+++ b/pkgs/by-name/is/isle-portable/wrapper.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  callPackage,
+  requireFile,
+  runCommand,
+  makeBinaryWrapper,
+  symlinkJoin,
+  isle-portable-unwrapped ? callPackage ./package.nix { },
+  _7zz,
+}:
+let
+  legoIslandIso = requireFile {
+    name = "LEGO_ISLANDI.ISO";
+    hash = "sha256-pefu/XcvGKcWYzaFldWeFEYdc7OUBgbmlgWyH2CnZec=";
+    message = "ISO file of Lego Island 1.1";
+  };
+
+  unpackedIso = runCommand "LEGO_ISLANDI-unpacked" { nativeBuildInputs = [ _7zz ]; } ''
+    mkdir "$out"
+    7zz x ${legoIslandIso} -o"$out"
+  '';
+
+in
+symlinkJoin (
+  finalAttrs:
+  let
+    # INI file with the LEGO Island Disk files in it
+    iniWithDisk = lib.recursiveUpdate finalAttrs.passthru.iniConfig {
+      isle = {
+        diskpath = "${unpackedIso}/DATA/disk";
+        cdpath = "${unpackedIso}";
+      };
+    };
+
+    # Properly quoted INI file
+    quotedIni = lib.mapAttrsRecursiveCond (as: (!lib.isDerivation as)) (
+      _: value: ''"${toString value}"''
+    ) iniWithDisk;
+
+    # Make a config ini file
+    iniFile =
+      runCommand "isle.ini"
+        {
+          passAsFile = [ "iniFile" ];
+
+          # Set the ISO path.
+          iniFile = lib.generators.toINI { } quotedIni;
+        }
+        ''
+          cp "$iniFilePath" "$out"
+        '';
+  in
+  {
+    inherit (isle-portable-unwrapped) version;
+    pname = "isle-portable-wrapped";
+
+    paths = [
+      isle-portable-unwrapped
+    ];
+
+    nativeBuildInputs = [
+      makeBinaryWrapper
+    ];
+
+    postBuild = ''
+      wrapProgram "$out/bin/isle" \
+        --add-flags "--ini ${iniFile}"
+    '';
+
+    passthru.unwrapped = isle-portable-unwrapped;
+
+    passthru.iniConfig = {
+      isle = {
+        diskpath = null;
+        cdpath = null;
+        mediapath = isle-portable-unwrapped;
+        savepath = "~/.local/share/isledecomp/isle";
+        "flip surfaces" = "false";
+        "full screen" = "true";
+        "exclusive full screen" = "true";
+        "wide view angle" = "true";
+        "3dsound" = "true";
+        "music" = "true";
+        "cursor sensitivity" = "4.000000";
+        "back buffers in video ram" = "-1";
+        "island quality" = "2";
+        "island texture" = "1";
+        "max lod" = "3.600000";
+        "max allowed extras" = "20";
+        "transition type" = "3";
+        "touch scheme" = "2";
+        "haptic" = "true";
+        "horizontal resolution" = "640";
+        "vertical resolution" = "480";
+        "exclusive x resolution" = "640";
+        "exclusive y resolution" = "480";
+        "exclusive framerate" = "60";
+        "frame delta" = "10";
+        "msaa" = "0";
+        "anisotropic" = "";
+      };
+
+      extensions = {
+        "texture loader" = "false";
+        "si loader" = "false";
+      };
+    };
+
+    meta = removeAttrs isle-portable-unwrapped.meta [ "position" ];
+  }
+)
