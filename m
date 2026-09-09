From: "zeno" <65364211+telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustdesk-flutter-unattended-wayland: init at 1.5.0
Date: Wed, 09 Sep 2026 20:40:56 +0000
Message-ID: <561724.patch.6abffd0c3c19@nixpkgs.nixlore.dev>
In-Reply-To: <561724@nixpkgs.nixlore.dev>
References: <561724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724/commits/6abffd0c3c19f10718be5ac65e03f3b870799b84
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909204056.C8GHwtPs6hFWDerOWZqaTMtgJGir99qaHimkBOHmzM0@z>

---
 pkgs/by-name/li/libdrmtap/package.nix         |  79 +++++++++++++
 .../README.md                                 |  27 +++++
 .../package.nix                               | 111 ++++++++++++++++++
 .../reenter-wrapper.patch                     |  19 +++
 pkgs/by-name/ru/rustdesk-flutter/package.nix  |  11 +-
 5 files changed, 246 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libdrmtap/package.nix
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/README.md
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/package.nix
 create mode 100644 pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/reenter-wrapper.patch

diff --git a/pkgs/by-name/li/libdrmtap/package.nix b/pkgs/by-name/li/libdrmtap/package.nix
new file mode 100644
index 000000000000..20cfcf2add55
--- /dev/null
+++ b/pkgs/by-name/li/libdrmtap/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libdrm,
+  libglvnd,
+  libva,
+  rustdesk-flutter,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libdrmtap";
+  inherit (rustdesk-flutter.libdrmtapSource) version;
+
+  src = fetchFromGitHub {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-source";
+    owner = "rustdesk-org";
+    repo = "libdrmtap";
+    inherit (rustdesk-flutter.libdrmtapSource) rev hash;
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "static"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libdrm
+    libglvnd
+    libva
+  ];
+
+  postPatch = ''
+    # Keep GPU libraries loaded lazily, with paths that work on NixOS.
+    substituteInPlace src/gpu_egl.c \
+      --replace-fail '"libEGL.so.1"' '"${lib.getLib libglvnd}/lib/libEGL.so.1"' \
+      --replace-fail '"libEGL.so"' '"${lib.getLib libglvnd}/lib/libEGL.so"' \
+      --replace-fail '"libGLESv2.so.2"' '"${lib.getLib libglvnd}/lib/libGLESv2.so.2"' \
+      --replace-fail '"libGLESv2.so"' '"${lib.getLib libglvnd}/lib/libGLESv2.so"'
+  '';
+
+  mesonFlags = [
+    # RustDesk loads the library in its own service and does not use the helper.
+    (lib.mesonEnable "helper" false)
+    (lib.mesonEnable "egl" true)
+  ];
+
+  doCheck = true;
+  # Integration tests require a DRM device.
+  mesonCheckFlags = [
+    "--suite"
+    "unit"
+  ];
+
+  postInstall = ''
+    moveToOutput lib/libdrmtap.a "$static"
+  '';
+
+  meta = {
+    description = "DRM/KMS screen capture library for Linux";
+    homepage = "https://github.com/rustdesk-org/libdrmtap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ telometto ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/README.md b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/README.md
new file mode 100644
index 000000000000..f348da81ce11
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/README.md
@@ -0,0 +1,27 @@
+# RustDesk unattended Wayland builds
+
+`rustdesk-flutter-unattended-wayland` enables upstream's `drm` and `drm-wake` features for unattended Wayland access using the same stable release as `rustdesk-flutter`.
+It inherits the source, Cargo dependencies, Flutter SDK, and Dart lockfiles from that package.
+Both variants install the `rustdesk` executable and the same desktop entries, so only one of them should be enabled on a system or user profile.
+
+DRM capture needs a root service running `rustdesk --service`, access to the host's DRM devices, and the `uinput` kernel module for remote input (installing the package does not configure the service nor authentication).
+The ID/relay backend is provided by the separate `services.rustdesk-server` module, not the desktop capture service.
+
+The library is loaded from an absolute Nix store path. After `sudo` strips library paths, session subprocesses re-enter the package wrapper so they run the same ELF as the service (required by upstream's IPC peer checks).
+The host system has to provide working `sudo`/`su` because binaries copied into the Nix store will not work for this.
+
+## Updating
+
+1. Update `rustdesk-flutter` to the desired stable release, including its source, Cargo dependencies, and Dart lockfiles
+2. Check the `LIBDRMTAP_SHA_PINNED` produced by the `build.py` script and update `libdrmtap` to that revision
+3. Check the `reenter-wrapper.patch`, the DRM loader path, and the `extended_text` substitution against the new source and inherited lockfile
+4. Verify the libdrmtap ABI and the `drm` / `drm-wake` features, then build both variants and run the package version test:
+
+```sh
+nix-build -A libdrmtap --no-out-link
+nix-build -A rustdesk-flutter --no-out-link
+nix-build -A rustdesk-flutter-unattended-wayland --no-out-link
+nix-build -A rustdesk-flutter-unattended-wayland.tests.version --no-out-link
+```
+
+Manually verify that unattended access actually works before relying on it (both greeter and lock-screen).
diff --git a/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/package.nix b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/package.nix
new file mode 100644
index 000000000000..bd604e53df0a
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  rustdesk-flutter,
+  libdrmtap,
+  libglvnd,
+  systemd,
+  procps,
+  coreutils,
+  findutils,
+  util-linux,
+  getent,
+  gawk,
+  gnugrep,
+  gnused,
+  which,
+  xdg-utils,
+  testers,
+}:
+
+rustdesk-flutter.overrideAttrs (
+  finalAttrs: previousAttrs: {
+    cargoBuildFeatures = previousAttrs.cargoBuildFeatures ++ [
+      "drm"
+      "drm-wake"
+    ];
+
+    __structuredAttrs = true;
+
+    # passAsFile is ignored with structured attributes.
+    pubspecLockFilePath = builtins.toFile "rustdesk-pubspec.lock" previousAttrs.pubspecLockFile;
+
+    patches = previousAttrs.patches ++ [ ./reenter-wrapper.patch ];
+
+    postPatch = ''
+      # Root must load the capture library from a trusted absolute path.
+      substituteInPlace libs/scrap/src/common/drmtap_dl.rs \
+        --replace-fail '/usr/lib/rustdesk/libdrmtap.so.0' '${lib.getLib libdrmtap}/lib/libdrmtap.so.0'
+      substituteInPlace src/platform/linux.rs \
+        --replace-fail '@rustdesk-wrapper@' '${placeholder "out"}/bin/rustdesk'
+      # Match the extended_text version in the inherited lockfile.
+      substituteInPlace flutter/pubspec.yaml \
+        --replace-fail 'extended_text: 14.0.0' 'extended_text: 15.0.2'
+    ''
+    + previousAttrs.postPatch;
+
+    # Prefer the host's setuid wrappers on NixOS; elsewhere sudo/su are found
+    # through the inherited PATH. Store sudo/su binaries are not setuid.
+    extraWrapProgramArgs =
+      let
+        extraArgs = [
+          "--prefix"
+          "LD_LIBRARY_PATH"
+          ":"
+          (lib.makeLibraryPath [ libglvnd ])
+          "--prefix"
+          "PATH"
+          ":"
+          "/run/wrappers/bin:${
+            lib.makeBinPath [
+              systemd
+              procps
+              coreutils
+              findutils
+              util-linux
+              getent
+              gawk
+              gnugrep
+              gnused
+              which
+              xdg-utils
+            ]
+          }"
+        ];
+      in
+      # Older Flutter builders still use a string for wrapper arguments.
+      if builtins.isList previousAttrs.extraWrapProgramArgs then
+        previousAttrs.extraWrapProgramArgs ++ extraArgs
+      else
+        "${lib.trim previousAttrs.extraWrapProgramArgs} ${lib.escapeShellArgs extraArgs}";
+
+    doInstallCheck = true;
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      rustLibrary="$out/app/$pname/lib/librustdesk.so"
+      test -x "$out/bin/rustdesk"
+      grep -aFq '${lib.getLib libdrmtap}/lib/libdrmtap.so.0' "$rustLibrary"
+      grep -aFq 'enable-drm-display-wake' "$rustLibrary"
+      grep -aFq "$out/bin/rustdesk" "$rustLibrary"
+      if grep -aFq '/usr/lib/rustdesk/libdrmtap.so.0' "$rustLibrary"; then
+        echo 'Unpatched DRM loader path in RustDesk' >&2
+        exit 1
+      fi
+
+      runHook postInstallCheck
+    '';
+
+    passthru = (previousAttrs.passthru or { }) // {
+      tests = (previousAttrs.passthru.tests or { }) // {
+        version = testers.testVersion {
+          package = finalAttrs.finalPackage;
+        };
+      };
+    };
+
+    meta = previousAttrs.meta // {
+      description = "Remote desktop client with unattended Wayland support";
+      maintainers = with lib.maintainers; [ telometto ];
+    };
+  }
+)
diff --git a/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/reenter-wrapper.patch b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/reenter-wrapper.patch
new file mode 100644
index 000000000000..156d7a090122
--- /dev/null
+++ b/pkgs/by-name/ru/rustdesk-flutter-unattended-wayland/reenter-wrapper.patch
@@ -0,0 +1,19 @@
+sudo removes loader env vars when starting a desktop session process.
+Re-enter the Nix wrapper to restore library and executable paths.
+The wrapper execs the same ELF and preserves the DRM IPC peer
+exec check.
+
+diff --git a/src/platform/linux.rs b/src/platform/linux.rs
+--- a/src/platform/linux.rs
++++ b/src/platform/linux.rs
+@@ -1415,7 +1415,9 @@ where
+         Some(id_name) => id_name,
+         None => get_active_user_id_name(),
+     };
+-    let cmd = std::env::current_exe()?;
++    // sudo clears loader vars: re-enter the Nix wrapper for the session.
++    // The wrapper execs the same ELF and preserves the DRM IPC executable check.
++    let cmd = PathBuf::from("@rustdesk-wrapper@");
+     if uid.is_empty() {
+         bail!("No valid uid");
+     }
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index 94d3ef3d7c70..660b99e41c00 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -266,7 +266,16 @@ flutter329.buildFlutterApplication (finalAttrs: {
     })
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+
+    libdrmtapSource = {
+      # Pinned by LIBDRMTAP_SHA_PINNED in build.py; update with RustDesk.
+      version = "0.5.8";
+      rev = "95d4d74549631aa5c39461300acfd2e106583cc9";
+      hash = "sha256-MOFUMlO8R84eI/oj9jjJZq0tuAaP9IZUeBd8gB8XQ+s=";
+    };
+  };
 
   meta = {
     description = "Virtual / remote desktop infrastructure for everyone! Open source TeamViewer / Citrix alternative";
