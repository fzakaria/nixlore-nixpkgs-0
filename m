From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timeshift: move to pkgs/by-name & refactor a bit
Date: Sun, 23 Nov 2025 17:46:37 +0000
Message-ID: <464332.patch.9b632787da09@nixpkgs.nixlore.dev>
In-Reply-To: <464332@nixpkgs.nixlore.dev>
References: <464332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464332/commits/9b632787da093f061ff68d3951dea9a37f74d181
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe relevant change:
- the manpage of timeshift is now in the same output as the binary
  (no output splitting)
---
 .../applications/backup/timeshift/default.nix | 36 -------
 .../applications/backup/timeshift/minimal.nix | 16 ----
 .../backup/timeshift/unwrapped.nix            | 83 ----------------
 .../applications/backup/timeshift/wrapper.nix | 60 ------------
 .../ti/timeshift-unwrapped/package.nix        | 84 ++++++++++++++++
 pkgs/by-name/ti/timeshift/package.nix         | 95 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 23 +++--
 7 files changed, 192 insertions(+), 205 deletions(-)
 delete mode 100644 pkgs/applications/backup/timeshift/default.nix
 delete mode 100644 pkgs/applications/backup/timeshift/minimal.nix
 delete mode 100644 pkgs/applications/backup/timeshift/unwrapped.nix
 delete mode 100644 pkgs/applications/backup/timeshift/wrapper.nix
 create mode 100644 pkgs/by-name/ti/timeshift-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ti/timeshift/package.nix

diff --git a/pkgs/applications/backup/timeshift/default.nix b/pkgs/applications/backup/timeshift/default.nix
deleted file mode 100644
index c5123672fbf2..000000000000
--- a/pkgs/applications/backup/timeshift/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  callPackage,
-  btrfs-progs,
-  coreutils,
-  cron,
-  debianutils,
-  grubPackage,
-  mount,
-  psmisc,
-  rsync,
-  timeshift-unwrapped,
-  umount,
-}:
-let
-  timeshift-wrapper = callPackage ./wrapper.nix { };
-in
-(timeshift-wrapper timeshift-unwrapped [
-  btrfs-progs
-  coreutils
-  cron
-  debianutils
-  grubPackage
-  mount
-  psmisc
-  rsync
-  umount
-]).overrideAttrs
-  (oldAttrs: {
-    meta = oldAttrs.meta // {
-      description = oldAttrs.meta.description;
-      longDescription = oldAttrs.meta.longDescription + ''
-        This package comes with runtime dependencies of command utilities provided by rsync, coreutils, mount, umount, psmisc, cron and btrfs.
-        If you want to use the commands provided by the system, use timeshift-minimal instead.
-      '';
-    };
-  })
diff --git a/pkgs/applications/backup/timeshift/minimal.nix b/pkgs/applications/backup/timeshift/minimal.nix
deleted file mode 100644
index e30c143419b0..000000000000
--- a/pkgs/applications/backup/timeshift/minimal.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{
-  callPackage,
-  timeshift-unwrapped,
-}:
-let
-  timeshift-wrapper = callPackage ./wrapper.nix { };
-in
-(timeshift-wrapper timeshift-unwrapped [ ]).overrideAttrs (oldAttrs: {
-  meta = oldAttrs.meta // {
-    description = oldAttrs.meta.description + " (without runtime dependencies)";
-    longDescription = oldAttrs.meta.longDescription + ''
-      This package is a wrapped version of timeshift-unwrapped
-      without runtime dependencies of command utilities.
-    '';
-  };
-})
diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
deleted file mode 100644
index 95980f5c5fd3..000000000000
--- a/pkgs/applications/backup/timeshift/unwrapped.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gettext,
-  help2man,
-  meson,
-  ninja,
-  pkg-config,
-  vala,
-  gtk3,
-  json-glib,
-  libgee,
-  util-linuxMinimal,
-  vte,
-  xapp,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "timeshift";
-  version = "25.07.7";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "timeshift";
-    tag = finalAttrs.version;
-    hash = "sha256-X3TwUkOeGzcgFM/4Fyfs8eQuGK2wHe3t13WSpIizX8s=";
-  };
-
-  postPatch = ''
-    for FILE in src/Core/Main.vala src/Utility/Device.vala; do
-      substituteInPlace "$FILE" \
-        --replace-fail "/sbin/blkid" "${lib.getExe' util-linuxMinimal "blkid"}"
-    done
-
-    substituteInPlace ./src/Utility/IconManager.vala \
-      --replace-fail "/usr/share" "$out/share"
-
-    # Substitute app_command to look for the `timeshift-gtk` in $out.
-    substituteInPlace ./src/timeshift-launcher \
-      --replace-fail "app_command='timeshift-gtk'" "app_command=$out/bin/timeshift-gtk"
-  '';
-
-  nativeBuildInputs = [
-    gettext
-    help2man
-    meson
-    ninja
-    pkg-config
-    vala
-  ];
-
-  buildInputs = [
-    gtk3
-    json-glib
-    libgee
-    vte
-    xapp
-  ];
-
-  env = lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
-
-  meta = {
-    description = "System restore tool for Linux";
-    longDescription = ''
-      TimeShift creates filesystem snapshots using rsync+hardlinks or BTRFS snapshots.
-      Snapshots can be restored using TimeShift installed on the system or from Live CD or USB.
-    '';
-    homepage = "https://github.com/linuxmint/timeshift";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      ShamrockLee
-      bobby285271
-    ];
-  };
-})
diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
deleted file mode 100644
index 11e27546334b..000000000000
--- a/pkgs/applications/backup/timeshift/wrapper.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  wrapGAppsHook3,
-  gdk-pixbuf,
-  librsvg,
-  xorg,
-  shared-mime-info,
-}:
-
-timeshift-unwrapped: runtimeDeps:
-stdenvNoCC.mkDerivation {
-  inherit (timeshift-unwrapped) pname version outputs;
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    xorg.lndir
-  ];
-
-  installPhase = ''
-    runHook preInstall
-  ''
-  + lib.concatMapStrings (outputName: ''
-    mkdir -p "''$${outputName}"
-    lndir -silent "${timeshift-unwrapped.${outputName}}" "''$${outputName}"
-  '') timeshift-unwrapped.outputs
-  + ''
-    runHook postInstall
-  '';
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs=(
-      --prefix PATH : "${lib.makeBinPath runtimeDeps}"
-    )
-    gappsWrapperArgs+=(
-      # Thumbnailers
-      --prefix XDG_DATA_DIRS : "${
-        lib.makeSearchPath "share" [
-          gdk-pixbuf
-          librsvg
-          shared-mime-info
-        ]
-      }"
-      "''${makeWrapperArgs[@]}"
-    )
-    wrapProgram "$out/bin/timeshift" "''${makeWrapperArgs[@]}"
-    wrapProgram "$out/bin/timeshift-gtk" "''${gappsWrapperArgs[@]}"
-    # Substitute app_command to look for the `timeshift-gtk` in $out.
-    unlink "$out/bin/timeshift-launcher"
-    substitute ${lib.getExe' timeshift-unwrapped "timeshift-launcher"} "$out/bin/timeshift-launcher" \
-      --replace-fail "app_command=${lib.getExe' timeshift-unwrapped "timeshift-gtk"}" "app_command=$out/bin/timeshift-gtk"
-    chmod +x "$out/bin/timeshift-launcher"
-  '';
-
-  inherit (timeshift-unwrapped) meta;
-}
diff --git a/pkgs/by-name/ti/timeshift-unwrapped/package.nix b/pkgs/by-name/ti/timeshift-unwrapped/package.nix
new file mode 100644
index 000000000000..fcc7ad463433
--- /dev/null
+++ b/pkgs/by-name/ti/timeshift-unwrapped/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gettext,
+  help2man,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  gtk3,
+  json-glib,
+  libgee,
+  util-linuxMinimal,
+  vte,
+  xapp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "timeshift-unwrapped";
+  version = "25.07.7";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "timeshift";
+    tag = finalAttrs.version;
+    hash = "sha256-X3TwUkOeGzcgFM/4Fyfs8eQuGK2wHe3t13WSpIizX8s=";
+  };
+
+  postPatch = ''
+    for FILE in src/Core/Main.vala src/Utility/Device.vala; do
+      substituteInPlace "$FILE" \
+        --replace-fail "/sbin/blkid" "${lib.getExe' util-linuxMinimal "blkid"}"
+    done
+
+    substituteInPlace ./src/Utility/IconManager.vala \
+      --replace-fail "/usr/share" "$out/share"
+
+    # Substitute app_command to look for the `timeshift-gtk` in $out.
+    substituteInPlace ./src/timeshift-launcher \
+      --replace-fail "app_command='timeshift-gtk'" "app_command=$out/bin/timeshift-gtk"
+  '';
+
+  nativeBuildInputs = [
+    gettext
+    help2man
+    meson
+    ninja
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    gtk3
+    json-glib
+    libgee
+    vte
+    xapp
+  ];
+
+  env = lib.optionalAttrs stdenv.cc.isGNU {
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+  };
+
+  meta = {
+    description = "System restore tool for Linux";
+    longDescription = ''
+      TimeShift creates filesystem snapshots using rsync+hardlinks or BTRFS snapshots.
+      Snapshots can be restored using TimeShift installed on the system or from Live CD or USB.
+    '';
+    homepage = "https://github.com/linuxmint/timeshift";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      ShamrockLee
+      bobby285271
+    ];
+  };
+})
diff --git a/pkgs/by-name/ti/timeshift/package.nix b/pkgs/by-name/ti/timeshift/package.nix
new file mode 100644
index 000000000000..33f9840c8370
--- /dev/null
+++ b/pkgs/by-name/ti/timeshift/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenvNoCC,
+  timeshift-unwrapped,
+  wrapGAppsHook3,
+  gdk-pixbuf,
+  librsvg,
+  lndir,
+  shared-mime-info,
+  runtimeDeps ? [ ],
+}:
+stdenvNoCC.mkDerivation {
+  pname = "timeshift";
+  inherit (timeshift-unwrapped) version outputs;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    lndir
+  ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.concatMapStrings (outputName: ''
+    mkdir -p "''$${outputName}"
+    lndir -silent "${timeshift-unwrapped.${outputName}}" "''$${outputName}"
+  '') timeshift-unwrapped.outputs
+  + ''
+    runHook postInstall
+  '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs=(
+      --prefix PATH : "${lib.makeBinPath runtimeDeps}"
+    )
+    gappsWrapperArgs+=(
+      # Thumbnailers
+      --prefix XDG_DATA_DIRS : "${
+        lib.makeSearchPath "share" [
+          gdk-pixbuf
+          librsvg
+          shared-mime-info
+        ]
+      }"
+      "''${makeWrapperArgs[@]}"
+    )
+    wrapProgram "$out/bin/timeshift" "''${makeWrapperArgs[@]}"
+    wrapProgram "$out/bin/timeshift-gtk" "''${gappsWrapperArgs[@]}"
+    # Substitute app_command to look for the `timeshift-gtk` in $out.
+    unlink "$out/bin/timeshift-launcher"
+    substitute ${lib.getExe' timeshift-unwrapped "timeshift-launcher"} "$out/bin/timeshift-launcher" \
+      --replace-fail "app_command=${lib.getExe' timeshift-unwrapped "timeshift-gtk"}" "app_command=$out/bin/timeshift-gtk"
+    chmod +x "$out/bin/timeshift-launcher"
+  '';
+
+  meta =
+    let
+      minimal = runtimeDeps == [ ];
+      runtimeDepsStr = lib.pipe runtimeDeps [
+        (lib.map lib.getName)
+        lib.reverseList
+        (
+          p:
+          lib.pipe p [
+            lib.tail
+            lib.reverseList
+            (lib.concatStringsSep ", ")
+          ]
+          + " and "
+          + lib.head p
+        )
+      ];
+    in
+    timeshift-unwrapped.meta
+    // {
+      description =
+        timeshift-unwrapped.meta.description + lib.optionalString minimal " (without runtime dependencies)";
+
+      longDescription =
+        timeshift-unwrapped.meta.longDescription
+        + "This package is a wrapped version of timeshift-unwrapped with"
+        + lib.optionalString minimal "out"
+        + " command line utility runtime dependencies"
+        + lib.optionalString (!minimal) " from ${runtimeDepsStr}"
+        + "."
+        + lib.optionalString (!minimal) ''
+
+          If you want to use the commands provided by the system, use timeshift-minimal instead.
+        '';
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d6f79d95a0..e303b83452ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12348,16 +12348,19 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  inherit
-    ({
-      timeshift-unwrapped = callPackage ../applications/backup/timeshift/unwrapped.nix { };
-      timeshift = callPackage ../applications/backup/timeshift { grubPackage = grub2; };
-      timeshift-minimal = callPackage ../applications/backup/timeshift/minimal.nix { };
-    })
-    timeshift-unwrapped
-    timeshift
-    timeshift-minimal
-    ;
+  timeshift-minimal = callPackage ../by-name/ti/timeshift/package.nix { };
+  timeshift = callPackage ../by-name/ti/timeshift/package.nix {
+    runtimeDeps = [
+      btrfs-progs
+      coreutils
+      cron
+      debianutils
+      grub2
+      psmisc
+      rsync
+      util-linux
+    ];
+  };
 
   tipp10 = qt6.callPackage ../applications/misc/tipp10 { };
 
