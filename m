From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-pass: move to by-name
Date: Sat, 30 May 2026 18:20:36 +0000
Message-ID: <526061.patch.c3d610f93dbc@nixpkgs.nixlore.dev>
In-Reply-To: <526061@nixpkgs.nixlore.dev>
References: <526061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526061/commits/c3d610f93dbc4d5dfbf917bd9c971adaa3062e74
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69e62efb88ebb0fa3aeda9c2efa045df9513ecaf)
---
 pkgs/by-name/ro/rofi-pass/package.nix  | 109 +++++++++++++++++++++++++
 pkgs/tools/security/pass/rofi-pass.nix | 109 -------------------------
 pkgs/top-level/all-packages.nix        |   1 -
 3 files changed, 109 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/by-name/ro/rofi-pass/package.nix
 delete mode 100644 pkgs/tools/security/pass/rofi-pass.nix

diff --git a/pkgs/by-name/ro/rofi-pass/package.nix b/pkgs/by-name/ro/rofi-pass/package.nix
new file mode 100644
index 000000000000..029dfb9cf37c
--- /dev/null
+++ b/pkgs/by-name/ro/rofi-pass/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  unstableGitUpdater,
+  coreutils,
+  util-linuxMinimal,
+  gnugrep,
+  libnotify,
+  pwgen,
+  findutils,
+  gawk,
+  gnused,
+  rofi,
+  # wayland-only deps
+  pass-wayland,
+  wl-clipboard,
+  wtype,
+  # x11-only deps
+  pass,
+  xclip,
+  xdotool,
+  # backend selector
+  backend ? "x11",
+}:
+
+assert lib.assertOneOf "backend" backend [
+  "x11"
+  "wayland"
+];
+
+stdenv.mkDerivation {
+  pname = "rofi-pass";
+  version = "2.0.2-unstable-2024-06-16";
+
+  src = fetchFromGitHub {
+    owner = "carnager";
+    repo = "rofi-pass";
+    rev = "37c4c862deb133a85b7d72989acfdbd2ef16b8ad";
+    hash = "sha256-1lPNj47vTPLBK7mVm+PngV8C/ZsjJ2EN4ffXGU2TlQo=";
+  };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -a rofi-pass $out/bin/rofi-pass
+
+    mkdir -p $out/share/doc/rofi-pass/
+    cp -a config.example $out/share/doc/rofi-pass/config.example
+
+    runHook postInstall
+  '';
+
+  wrapperPath = lib.makeBinPath (
+    [
+      coreutils
+      findutils
+      gawk
+      gnugrep
+      gnused
+      libnotify
+      pwgen
+      rofi
+      util-linuxMinimal
+    ]
+    ++ lib.optionals (backend == "x11") [
+      (pass.withExtensions (ext: [ ext.pass-otp ]))
+      xclip
+      xdotool
+    ]
+    ++ lib.optionals (backend == "wayland") [
+      (pass-wayland.withExtensions (ext: [ ext.pass-otp ]))
+      wl-clipboard
+      wtype
+    ]
+  );
+
+  fixupPhase = ''
+    runHook preFixup
+
+    patchShebangs $out/bin
+
+    wrapProgram $out/bin/rofi-pass \
+      --prefix PATH : "$wrapperPath" \
+      --set-default ROFI_PASS_BACKEND ${if backend == "wayland" then "wtype" else "xdotool"} \
+      --set-default ROFI_PASS_CLIPBOARD_BACKEND ${
+        if backend == "wayland" then "wl-clipboard" else "xclip"
+      }
+
+    runHook postFixup
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Script to make rofi work with password-store";
+    mainProgram = "rofi-pass";
+    homepage = "https://github.com/carnager/rofi-pass";
+    license = lib.licenses.gpl3;
+    platforms = with lib.platforms; linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/security/pass/rofi-pass.nix b/pkgs/tools/security/pass/rofi-pass.nix
deleted file mode 100644
index 029dfb9cf37c..000000000000
--- a/pkgs/tools/security/pass/rofi-pass.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeBinaryWrapper,
-  unstableGitUpdater,
-  coreutils,
-  util-linuxMinimal,
-  gnugrep,
-  libnotify,
-  pwgen,
-  findutils,
-  gawk,
-  gnused,
-  rofi,
-  # wayland-only deps
-  pass-wayland,
-  wl-clipboard,
-  wtype,
-  # x11-only deps
-  pass,
-  xclip,
-  xdotool,
-  # backend selector
-  backend ? "x11",
-}:
-
-assert lib.assertOneOf "backend" backend [
-  "x11"
-  "wayland"
-];
-
-stdenv.mkDerivation {
-  pname = "rofi-pass";
-  version = "2.0.2-unstable-2024-06-16";
-
-  src = fetchFromGitHub {
-    owner = "carnager";
-    repo = "rofi-pass";
-    rev = "37c4c862deb133a85b7d72989acfdbd2ef16b8ad";
-    hash = "sha256-1lPNj47vTPLBK7mVm+PngV8C/ZsjJ2EN4ffXGU2TlQo=";
-  };
-
-  nativeBuildInputs = [ makeBinaryWrapper ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -a rofi-pass $out/bin/rofi-pass
-
-    mkdir -p $out/share/doc/rofi-pass/
-    cp -a config.example $out/share/doc/rofi-pass/config.example
-
-    runHook postInstall
-  '';
-
-  wrapperPath = lib.makeBinPath (
-    [
-      coreutils
-      findutils
-      gawk
-      gnugrep
-      gnused
-      libnotify
-      pwgen
-      rofi
-      util-linuxMinimal
-    ]
-    ++ lib.optionals (backend == "x11") [
-      (pass.withExtensions (ext: [ ext.pass-otp ]))
-      xclip
-      xdotool
-    ]
-    ++ lib.optionals (backend == "wayland") [
-      (pass-wayland.withExtensions (ext: [ ext.pass-otp ]))
-      wl-clipboard
-      wtype
-    ]
-  );
-
-  fixupPhase = ''
-    runHook preFixup
-
-    patchShebangs $out/bin
-
-    wrapProgram $out/bin/rofi-pass \
-      --prefix PATH : "$wrapperPath" \
-      --set-default ROFI_PASS_BACKEND ${if backend == "wayland" then "wtype" else "xdotool"} \
-      --set-default ROFI_PASS_CLIPBOARD_BACKEND ${
-        if backend == "wayland" then "wl-clipboard" else "xclip"
-      }
-
-    runHook postFixup
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Script to make rofi work with password-store";
-    mainProgram = "rofi-pass";
-    homepage = "https://github.com/carnager/rofi-pass";
-    license = lib.licenses.gpl3;
-    platforms = with lib.platforms; linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c79d5a2ad648..21faa810edfb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9938,7 +9938,6 @@ with pkgs;
     ;
   rke2 = rke2_stable;
 
-  rofi-pass = callPackage ../tools/security/pass/rofi-pass.nix { };
   rofi-pass-wayland = rofi-pass.override {
     backend = "wayland";
   };
