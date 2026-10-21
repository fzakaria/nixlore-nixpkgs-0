From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] dms-shell: rename to dux-shell, 1.6.3 -> 2.0.0
Date: Wed, 21 Oct 2026 14:49:11 +0000
Message-ID: <576876.patch.01ff9c48448e@nixpkgs.nixlore.dev>
In-Reply-To: <576876@nixpkgs.nixlore.dev>
References: <576876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576876/commits/01ff9c48448e3d124a899c701abf3102157bf22d
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dms-shell/package.nix | 123 -------------------------
 pkgs/by-name/du/dux-shell/package.nix | 127 ++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix            |   1 +
 3 files changed, 128 insertions(+), 123 deletions(-)
 delete mode 100644 pkgs/by-name/dm/dms-shell/package.nix
 create mode 100644 pkgs/by-name/du/dux-shell/package.nix

diff --git a/pkgs/by-name/dm/dms-shell/package.nix b/pkgs/by-name/dm/dms-shell/package.nix
deleted file mode 100644
index a9ea4ce12a0c..000000000000
--- a/pkgs/by-name/dm/dms-shell/package.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  makeWrapper,
-  nix-update-script,
-  coreutils,
-  fprintd,
-  kdePackages,
-  pam,
-  pam_u2f,
-  qt6,
-}:
-
-buildGoModule (
-  finalAttrs:
-  let
-    qmlPkgs = with kdePackages; [
-      kirigami.unwrapped
-      sonnet
-      qtmultimedia
-      qtimageformats
-      kimageformats
-    ];
-
-    qmlImportPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtQmlPrefix}") qmlPkgs);
-    qtPluginPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtPluginPrefix}") qmlPkgs);
-  in
-  {
-    pname = "dms-shell";
-    version = "1.6.3";
-
-    src = fetchFromGitHub {
-      owner = "AvengeMedia";
-      repo = "DankMaterialShell";
-      tag = "v${finalAttrs.version}";
-      fetchSubmodules = true;
-      hash = "sha256-WRgr/uTGEQ6YWwFxOHqHU9+5s2ktAyfzrVd2gdTuShs=";
-    };
-
-    sourceRoot = "${finalAttrs.src.name}/core";
-
-    vendorHash = "sha256-ejDi+TzstUtxtWpcl5yYw4UZuTnZraOsIdJuXPKxJ6s=";
-
-    tags = [ "withshell" ];
-
-    ldflags = [
-      "-s"
-      "-w"
-      "-X main.Version=${finalAttrs.version}"
-    ];
-
-    subPackages = [ "cmd/dms" ];
-
-    nativeBuildInputs = [
-      installShellFiles
-      makeWrapper
-    ];
-
-    preBuild = ''
-      chmod -R u+w ../quickshell
-
-      substituteInPlace ../quickshell/assets/pam/fprint \
-        --replace-fail pam_fprintd.so ${fprintd}/lib/security/pam_fprintd.so \
-        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so \
-        --replace-fail pam_permit.so ${pam}/lib/security/pam_permit.so
-
-      substituteInPlace ../quickshell/assets/pam/u2f \
-        --replace-fail pam_u2f.so ${pam_u2f}/lib/security/pam_u2f.so \
-        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so \
-        --replace-fail pam_permit.so ${pam}/lib/security/pam_permit.so
-
-      substituteInPlace ../quickshell/assets/pam/other \
-        --replace-fail pam_deny.so ${pam}/lib/security/pam_deny.so
-
-      make sync-shell
-    '';
-
-    postInstall = ''
-      install -D ${finalAttrs.src}/assets/dms-open.desktop \
-        $out/share/applications/dms-open.desktop
-      install -D ${finalAttrs.src}/assets/com.danklinux.dms.desktop \
-        $out/share/applications/com.danklinux.dms.desktop
-      install -D ${finalAttrs.src}/assets/com.danklinux.dms.notepad.desktop \
-        $out/share/applications/com.danklinux.dms.notepad.desktop
-      install -D ${finalAttrs.src}/core/assets/danklogo.svg \
-        $out/share/icons/hicolor/scalable/apps/danklogo.svg
-
-      wrapProgram $out/bin/dms \
-        --run 'export DMS_ORIG_NIXPKGS_QT6_QML_IMPORT_PATH="''${NIXPKGS_QT6_QML_IMPORT_PATH:-}"' \
-        --run 'export DMS_ORIG_QT_PLUGIN_PATH="''${QT_PLUGIN_PATH:-}"' \
-        --prefix "NIXPKGS_QT6_QML_IMPORT_PATH" ":" "${qmlImportPath}" \
-        --prefix "QT_PLUGIN_PATH" ":" "${qtPluginPath}"
-
-      install -Dm644 ${finalAttrs.src}/assets/systemd/dms.service \
-        $out/lib/systemd/user/dms.service
-
-      substituteInPlace $out/lib/systemd/user/dms.service \
-        --replace-fail /usr/bin/dms $out/bin/dms \
-        --replace-fail /bin/kill ${coreutils}/bin/kill
-
-      installShellCompletion --cmd dms \
-        --bash <($out/bin/dms completion bash) \
-        --fish <($out/bin/dms completion fish) \
-        --zsh <($out/bin/dms completion zsh)
-    '';
-
-    passthru = {
-      updateScript = nix-update-script { };
-    };
-
-    meta = {
-      description = "DankMaterialShell - Desktop shell for wayland compositors built with Quickshell & GO";
-      homepage = "https://danklinux.com";
-      changelog = "https://github.com/AvengeMedia/DankMaterialShell/releases/tag/v${finalAttrs.version}";
-      license = lib.licenses.mit;
-      teams = [ lib.teams.duxlabs ];
-      mainProgram = "dms";
-      platforms = lib.platforms.linux;
-    };
-  }
-)
diff --git a/pkgs/by-name/du/dux-shell/package.nix b/pkgs/by-name/du/dux-shell/package.nix
new file mode 100644
index 000000000000..1e4db45d69b6
--- /dev/null
+++ b/pkgs/by-name/du/dux-shell/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
+  nix-update-script,
+  coreutils,
+  fprintd,
+  kdePackages,
+  pam,
+  pam_u2f,
+  qt6,
+}:
+
+buildGo127Module (
+  finalAttrs:
+  let
+    qmlPkgs = with kdePackages; [
+      kirigami.unwrapped
+      sonnet
+      qtmultimedia
+      qtimageformats
+      kimageformats
+    ];
+
+    qmlImportPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtQmlPrefix}") qmlPkgs);
+    qtPluginPath = lib.concatStringsSep ":" (map (o: "${o}/${qt6.qtbase.qtPluginPrefix}") qmlPkgs);
+  in
+  {
+    pname = "dux-shell";
+    version = "2.0.0";
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "duxlabs-dev";
+      repo = "dux-shell";
+      tag = "v${finalAttrs.version}";
+      fetchSubmodules = true;
+      hash = "sha256-TLb0rbQlxBJOFTVzp7PMEZiKytWn4UnJE2Gfpa+wrbk=";
+    };
+
+    sourceRoot = "${finalAttrs.src.name}/core";
+
+    vendorHash = "sha256-fN7v7DuWaqhtD28cTr0FZUIyW7nUqhQoVuatsL2fuo4=";
+
+    tags = [ "withshell" ];
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.Version=${finalAttrs.version}"
+    ];
+
+    subPackages = [ "cmd/dms" ];
+
+    nativeBuildInputs = [
+      installShellFiles
+      makeWrapper
+    ];
+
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
+
+      make sync-shell
+    '';
+
+    postInstall = ''
+      install -D ${finalAttrs.src}/assets/dms-open.desktop \
+        $out/share/applications/dms-open.desktop
+      install -D ${finalAttrs.src}/assets/dev.duxlabs.shell.desktop \
+        $out/share/applications/dev.duxlabs.shell.desktop
+      install -D ${finalAttrs.src}/assets/dev.duxlabs.shell.notepad.desktop \
+        $out/share/applications/dev.duxlabs.shell.notepad.desktop
+      install -D ${finalAttrs.src}/assets/dev.duxlabs.shell.svg \
+        $out/share/icons/hicolor/scalable/apps/dev.duxlabs.shell.svg
+      install -D ${finalAttrs.src}/core/assets/danklogo.svg \
+        $out/share/icons/hicolor/scalable/apps/danklogo.svg
+
+      wrapProgram $out/bin/dms \
+        --run 'export DMS_ORIG_NIXPKGS_QT6_QML_IMPORT_PATH="''${NIXPKGS_QT6_QML_IMPORT_PATH:-}"' \
+        --run 'export DMS_ORIG_QT_PLUGIN_PATH="''${QT_PLUGIN_PATH:-}"' \
+        --prefix "NIXPKGS_QT6_QML_IMPORT_PATH" ":" "${qmlImportPath}" \
+        --prefix "QT_PLUGIN_PATH" ":" "${qtPluginPath}"
+
+      install -Dm644 ${finalAttrs.src}/assets/systemd/dms.service \
+        $out/lib/systemd/user/dms.service
+
+      substituteInPlace $out/lib/systemd/user/dms.service \
+        --replace-fail /usr/bin/dms $out/bin/dms \
+        --replace-fail /bin/kill ${coreutils}/bin/kill
+
+      installShellCompletion --cmd dms \
+        --bash <($out/bin/dms completion bash) \
+        --fish <($out/bin/dms completion fish) \
+        --zsh <($out/bin/dms completion zsh)
+    '';
+
+    passthru = {
+      updateScript = nix-update-script { };
+    };
+
+    meta = {
+      description = "Desktop shell for Wayland compositors built with Quickshell and Go";
+      homepage = "https://duxlabs.dev";
+      changelog = "https://github.com/duxlabs-dev/dux-shell/releases/tag/v${finalAttrs.version}";
+      license = lib.licenses.mit;
+      teams = [ lib.teams.duxlabs ];
+      mainProgram = "dms";
+      platforms = lib.platforms.linux;
+    };
+  }
+)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45e457ae178c..d5e8f838ee65 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -731,6 +731,7 @@ mapAliases {
   dleyna-core = throw "'dleyna-core' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-renderer = throw "'dleyna-renderer' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
   dleyna-server = throw "'dleyna-server' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
+  dms-shell = warnAlias "'dms-shell' has been renamed to 'dux-shell'" dux-shell; # Added 2026-10-20
   dnscrypt-proxy2 = throw "'dnscrypt-proxy2' has been renamed to/replaced by 'dnscrypt-proxy'"; # Converted to throw 2025-10-27
   dnslink-std-go = throw "'dnslink-std-go' has been removed as it is broken, unmaintained, and upstream archived the project in July 2026"; # Added 2026-09-18
   dnsmon-go = throw "'dnsmon-go' has been removed because upstream archived the project in August 2025."; # Added 2026-09-02
