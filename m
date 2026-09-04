From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dms-shell: 1.5.3 -> 1.6.1
Date: Fri, 04 Sep 2026 06:23:05 +0000
Message-ID: <559755.patch.9d32272f7680@nixpkgs.nixlore.dev>
In-Reply-To: <559755@nixpkgs.nixlore.dev>
References: <559755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559755/commits/9d32272f7680228340a3bf6c2420ca6bd08c37e1
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/dms-shell.nix | 30 ++----------
 pkgs/by-name/dm/dms-shell/package.nix        | 51 ++++++++++++++------
 2 files changed, 39 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/programs/wayland/dms-shell.nix b/nixos/modules/programs/wayland/dms-shell.nix
index b24253b57c23..6cf4c40a53b0 100644
--- a/nixos/modules/programs/wayland/dms-shell.nix
+++ b/nixos/modules/programs/wayland/dms-shell.nix
@@ -29,15 +29,13 @@ let
   builtInRemovedMsg = "This is now built-in in DMS and doesn't need additional dependencies.";
 
   optionalPackages =
-    optionals cfg.enableSystemMonitoring [ pkgs.dgop ]
-    ++ optionals cfg.enableVPN [
+    optionals cfg.enableVPN [
       pkgs.glib
       pkgs.networkmanager
     ]
     ++ optional cfg.enableDynamicTheming pkgs.matugen
     ++ optional cfg.enableAudioWavelength pkgs.cava
-    ++ optional cfg.enableCalendarEvents pkgs.khal
-    ++ optional cfg.enableClipboardPaste pkgs.wtype;
+    ++ optional cfg.enableCalendarEvents pkgs.khal;
 in
 {
   imports = [
@@ -47,6 +45,8 @@ in
       path ++ [ "enableSystemSound" ]
     ) "qtmultimedia is now included on dms-shell package.")
     (lib.mkRemovedOptionModule (path ++ [ "enableClipboard" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableSystemMonitoring" ]) builtInRemovedMsg)
+    (lib.mkRemovedOptionModule (path ++ [ "enableClipboardPaste" ]) builtInRemovedMsg)
   ];
 
   options.programs.dms-shell = {
@@ -86,17 +86,6 @@ in
       };
     };
 
-    enableSystemMonitoring = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to install dependencies required for system monitoring widgets.
-        This includes process list viewers and system resource monitors.
-
-        Requires: dgop
-      '';
-    };
-
     enableVPN = mkOption {
       type = types.bool;
       default = true;
@@ -141,17 +130,6 @@ in
       '';
     };
 
-    enableClipboardPaste = mkOption {
-      type = types.bool;
-      default = true;
-      description = ''
-        Whether to install dependencies required for pasting directly from the clipboard history support.
-        This enables pressing Shift+Return for pasting entries from the clipboard history.
-
-        Requires: wtype
-      '';
-    };
-
     quickshell = {
       package = mkPackageOption pkgs "quickshell" { };
     };
diff --git a/pkgs/by-name/dm/dms-shell/package.nix b/pkgs/by-name/dm/dms-shell/package.nix
index 4df1740c2c12..1132c9257267 100644
--- a/pkgs/by-name/dm/dms-shell/package.nix
+++ b/pkgs/by-name/dm/dms-shell/package.nix
@@ -4,11 +4,12 @@
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
-  procps,
   nix-update-script,
-  bashNonInteractive,
+  coreutils,
   fprintd,
   kdePackages,
+  pam,
+  pam_u2f,
   qt6,
 }:
 
@@ -28,18 +29,21 @@ buildGoModule (
   in
   {
     pname = "dms-shell";
-    version = "1.5.3";
+    version = "1.6.1";
 
     src = fetchFromGitHub {
       owner = "AvengeMedia";
       repo = "DankMaterialShell";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-aTNuC9NDBnYAeEtFsleeUwmGX3AZlKOutbl+LQRPkmQ=";
+      fetchSubmodules = true;
+      hash = "sha256-q8ciRRLhTMKsGl7OPU8v5sqToY64Fm61SeIHYOAEyjI=";
     };
 
     sourceRoot = "${finalAttrs.src.name}/core";
 
-    vendorHash = "sha256-nvxFHQhOfBGl3h51fgYDb39K0NCj+H8mAEyKr1qOwJQ=";
+    vendorHash = "sha256-Ls6Dquwt0fzDCEjZ6FfTsZTXDI8408mFdByv/OWHVgI=";
+
+    tags = [ "withshell" ];
 
     ldflags = [
       "-s"
@@ -54,17 +58,38 @@ buildGoModule (
       makeWrapper
     ];
 
-    postInstall = ''
-      mkdir -p $out/share/quickshell/dms
-      cp -r ${finalAttrs.src}/quickshell/. $out/share/quickshell/dms/
+    preBuild = ''
+      chmod -R u+w ../quickshell
+
+      substituteInPlace ../quickshell/assets/pam/fprint \
+        --replace-fail pam_fprintd.so ${fprintd}/lib/security/pam_fprintd.so \
+        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so \
+        --replace-fail pam_permit.so ${pam}/lib/security/pam_permit.so
+
+      substituteInPlace ../quickshell/assets/pam/u2f \
+        --replace-fail pam_u2f.so ${pam_u2f}/lib/security/pam_u2f.so \
+        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so \
+        --replace-fail pam_permit.so ${pam}/lib/security/pam_permit.so
+
+      substituteInPlace ../quickshell/assets/pam/other \
+        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so
 
+      make sync-shell
+    '';
+
+    postInstall = ''
       install -D ${finalAttrs.src}/assets/dms-open.desktop \
         $out/share/applications/dms-open.desktop
+      install -D ${finalAttrs.src}/assets/com.danklinux.dms.desktop \
+        $out/share/applications/com.danklinux.dms.desktop
+      install -D ${finalAttrs.src}/assets/com.danklinux.dms.notepad.desktop \
+        $out/share/applications/com.danklinux.dms.notepad.desktop
       install -D ${finalAttrs.src}/core/assets/danklogo.svg \
         $out/share/hicolor/scalable/apps/danklogo.svg
 
       wrapProgram $out/bin/dms \
-        --add-flags "-c $out/share/quickshell/dms" \
+        --run 'export DMS_ORIG_NIXPKGS_QT6_QML_IMPORT_PATH="''${NIXPKGS_QT6_QML_IMPORT_PATH:-}"' \
+        --run 'export DMS_ORIG_QT_PLUGIN_PATH="''${QT_PLUGIN_PATH:-}"' \
         --prefix "NIXPKGS_QT6_QML_IMPORT_PATH" ":" "${qmlImportPath}" \
         --prefix "QT_PLUGIN_PATH" ":" "${qtPluginPath}"
 
@@ -73,13 +98,7 @@ buildGoModule (
 
       substituteInPlace $out/lib/systemd/user/dms.service \
         --replace-fail /usr/bin/dms $out/bin/dms \
-        --replace-fail /usr/bin/pkill ${procps}/bin/pkill
-
-      substituteInPlace $out/share/quickshell/dms/Modules/Greetd/assets/dms-greeter \
-        --replace-fail /bin/bash ${bashNonInteractive}/bin/bash
-
-      substituteInPlace $out/share/quickshell/dms/assets/pam/fprint \
-        --replace-fail pam_fprintd.so ${fprintd}/lib/security/pam_fprintd.so
+        --replace-fail /bin/kill ${coreutils}/bin/kill
 
       installShellCompletion --cmd dms \
         --bash <($out/bin/dms completion bash) \
