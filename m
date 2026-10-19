From: "Aaron" <85681241+27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 04:11:35 +0000
Message-ID: <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
In-Reply-To: <575839@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839/commits/6010c68c6ffea7a8db7a989c43e08ee3d461ba3f
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the desktop app and the terminal build, magpie-cli, which is the
same expression with the GUI disabled.

pkgs.magpie was a throw left over from Budgie's removed window manager;
drop it so the name can be used for this package.

Assisted-by: DeepSeek Harness, DeepSeek-V4.1-Flash-1017
---
 doc/release-notes/rl-2611.section.md     |   2 +
 pkgs/by-name/ma/magpie/nix-support.patch |  83 +++++++++++
 pkgs/by-name/ma/magpie/package.nix       | 176 +++++++++++++++++++++++
 pkgs/top-level/aliases.nix               |   1 -
 pkgs/top-level/all-packages.nix          |   2 +
 5 files changed, 263 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ma/magpie/nix-support.patch
 create mode 100644 pkgs/by-name/ma/magpie/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index dbbeee9e7f41..a475eea501a7 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -358,6 +358,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `pkgs.magpie` no longer throws: it now provides the [magpie](https://usemagpie.ai/) model picker. The terminal build is `magpie-cli`.
+
 - `super-productivity` has been updated. The binary has been renamed from `super-productivity` to `superproductivity`. A symlink from the old name is provided for backward compatibility.
 
 - `buildFHSEnv`, `appimageTools.wrapAppImage`, and `appimageTools.wrapType2` now support the `finalAttrs` pattern. When using `wrapAppImage`, it is now recommended to pass the extracted AppImage to the `contents` attribute (instead of `src`), to avoid shadowing `src`. Passing the extracted contents to `src` is now deprecated and will be removed in a future release.
diff --git a/pkgs/by-name/ma/magpie/nix-support.patch b/pkgs/by-name/ma/magpie/nix-support.patch
new file mode 100644
index 000000000000..1df8d6e34f4c
--- /dev/null
+++ b/pkgs/by-name/ma/magpie/nix-support.patch
@@ -0,0 +1,83 @@
+diff --git a/internal/autostart/autostart.go b/internal/autostart/autostart.go
+index 5cbb147..a626f1e 100644
+--- a/internal/autostart/autostart.go
++++ b/internal/autostart/autostart.go
+@@ -16,6 +16,9 @@ import (
+ // Arg is what magpie is started with at login: the tray, no window.
+ const Arg = "tray"
+ 
++// nixSelf is the installed program, set at build time.
++var nixSelf string
++
+ // Enabled reports whether magpie opens at login.
+ func Enabled() bool { return enabled() }
+ 
+@@ -42,6 +45,12 @@ func self() (string, error) {
+ 	if p := os.Getenv("APPIMAGE"); p != "" {
+ 		return p, nil
+ 	}
++	if nixSelf != "" {
++		if p, err := filepath.EvalSymlinks(nixSelf); err == nil {
++			return p, nil
++		}
++		return nixSelf, nil
++	}
+ 	exe, err := os.Executable()
+ 	if err != nil {
+ 		return "", err
+diff --git a/internal/gui/instance_unix.go b/internal/gui/instance_unix.go
+index 3aea007..5f4fb7e 100644
+--- a/internal/gui/instance_unix.go
++++ b/internal/gui/instance_unix.go
+@@ -38,7 +38,7 @@ func instanceLock(dir, exe string) string {
+ // app bundle, or Homebrew's.
+ func installedCopy(exe string) bool {
+ 	exe = filepath.ToSlash(exe)
+-	return strings.Contains(exe, ".app/Contents/MacOS/") || strings.Contains(exe, "/Cellar/magpie/")
++	return strings.Contains(exe, ".app/Contents/MacOS/") || strings.Contains(exe, "/Cellar/magpie/") || strings.Contains(exe, "/nix/store/")
+ }
+ 
+ // holdInstance takes the lock at path for this process, or reports that
+diff --git a/internal/gui/scheme_linux.go b/internal/gui/scheme_linux.go
+index 301b093..4e15e31 100644
+--- a/internal/gui/scheme_linux.go
++++ b/internal/gui/scheme_linux.go
+@@ -11,6 +11,7 @@ import (
+ 
+ 	"github.com/yetone/magpie/internal/appdir"
+ 	"github.com/yetone/magpie/internal/proc"
++	"github.com/yetone/magpie/internal/update"
+ )
+ 
+ // desktopIcon is the entry's Icon=magpie, put in the user's icon theme: the
+@@ -36,6 +37,9 @@ func dataHome() string {
+ // installed beside it. An entry that already runs this executable, claims
+ // it and names the window class is left alone.
+ func registerScheme() error {
++	if update.NixBuild != "" {
++		return nil
++	}
+ 	// The package supplies the host entry; this executable is inside the sandbox.
+ 	if os.Getenv("FLATPAK_ID") != "" {
+ 		return nil
+diff --git a/internal/update/update.go b/internal/update/update.go
+index 0d4d64d..bfb1a97 100644
+--- a/internal/update/update.go
++++ b/internal/update/update.go
+@@ -103,10 +103,16 @@ func LatestIn(ctx context.Context, lang string) (*Release, error) {
+ 	return &r, nil
+ }
+ 
++// NixBuild marks a build whose updates belong to the package manager.
++var NixBuild string
++
+ // Released reports whether v is a release version rather than a build from
+ // source ("dev", "0bcb2cc-dirty", git describe's "v0.1.0-3-g0bcb2cc");
+ // only releases update themselves.
+ func Released(v string) bool {
++	if NixBuild != "" {
++		return false
++	}
+ 	s := parse(v)
+ 	return s != nil && !describe.MatchString(s.pre) && !strings.Contains(s.pre, "dirty")
+ }
diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
new file mode 100644
index 000000000000..f290e107afbf
--- /dev/null
+++ b/pkgs/by-name/ma/magpie/package.nix
@@ -0,0 +1,176 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildGoModule,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+  webkitgtk_4_1,
+  xdg-utils,
+  glib-networking,
+  bun,
+  makeBinaryWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  nix-update-script,
+  versionCheckHook,
+  # False builds the terminal-only magpie-cli.
+  withGui ? true,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "magpie" + lib.optionalString (!withGui) "-cli";
+  version = "0.1.1290";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "yetone";
+    repo = "magpie";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tgJsEWAgc4HTBVr93Ly0/oPg2hsr44nezYzTqxd6ltk=";
+  };
+
+  vendorHash = "sha256-pBk3sQZ9/1sVdz2ZteBGgQrI49fDfgsQ8ur7pzM477A=";
+
+  subPackages = [ "." ];
+
+  # See nix-support.patch for the Nix-specific behaviour.
+  patches = [ ./nix-support.patch ];
+
+  env = {
+    CGO_ENABLED = if withGui then "1" else "0";
+  }
+  // lib.optionalAttrs (withGui && stdenv.hostPlatform.isDarwin) {
+    CGO_CFLAGS = "-mmacosx-version-min=${stdenv.hostPlatform.darwinMinVersion}";
+    CGO_LDFLAGS = "-mmacosx-version-min=${stdenv.hostPlatform.darwinMinVersion}";
+  };
+
+  # `gtk3` picks GTK 3 and WebKitGTK 4.1 over Wails' default GTK 4 and
+  # WebKitGTK 6.
+  tags =
+    if withGui then
+      [ "production" ] ++ lib.optionals stdenv.hostPlatform.isLinux [ "gtk3" ]
+    else
+      [ "nogui" ];
+
+  # The autostart entry has to name the wrapper, which only exists at build
+  # time, so it is passed in rather than read from os.Executable().
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=github.com/yetone/magpie/internal/autostart.nixSelf=${placeholder "out"}/bin/magpie"
+    "-X=github.com/yetone/magpie/internal/update.NixBuild=1"
+  ];
+
+  nativeBuildInputs =
+    lib.optionals (withGui && stdenv.hostPlatform.isLinux) [
+      pkg-config
+      wrapGAppsHook3
+      copyDesktopItems
+    ]
+    # The Linux GUI is wrapped by wrapGAppsHook3; everything else needs a
+    # wrapper of its own for MAGPIE_BUN (and xdg-open on Linux).
+    ++ lib.optionals (!withGui || stdenv.hostPlatform.isDarwin) [ makeBinaryWrapper ];
+
+  buildInputs = lib.optionals (withGui && stdenv.hostPlatform.isLinux) [
+    gtk3
+    webkitgtk_4_1
+    # libsoup's HTTPS is the GIO TLS module. Without it the window loads
+    # local pages, then fails every remote image and request.
+    glib-networking
+  ];
+
+  # Tests need a real GUI and keychain; versionCheckHook runs the binary.
+  doCheck = false;
+
+  # The entry and icons magpie would otherwise write into $HOME on first start.
+  desktopItems = lib.optionals (withGui && stdenv.hostPlatform.isLinux) [
+    (makeDesktopItem {
+      name = "magpie";
+      desktopName = "magpie";
+      genericName = "Model picker";
+      comment = "Every agent's model. One place.";
+      exec = "magpie %u";
+      icon = "magpie";
+      terminal = false;
+      categories = [
+        "Development"
+        "Utility"
+      ];
+      mimeTypes = [ "x-scheme-handler/magpie" ];
+      startupWMClass = "magpie";
+    })
+  ];
+
+  postInstall =
+    lib.optionalString (withGui && stdenv.hostPlatform.isLinux) ''
+      install -Dm644 internal/gui/icon-256.png \
+        "$out/share/icons/hicolor/256x256/apps/magpie.png"
+      install -Dm644 internal/gui/icon-1024.png \
+        "$out/share/icons/hicolor/1024x1024/apps/magpie.png"
+      install -Dm644 build/icon/magpie.svg \
+        "$out/share/icons/hicolor/scalable/apps/magpie.svg"
+    ''
+    # The URL scheme, autostart and bundle layout `make app` produces.
+    + lib.optionalString (withGui && stdenv.hostPlatform.isDarwin) ''
+      app="$out/Applications/magpie.app"
+      mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
+      mv "$out/bin/magpie" "$app/Contents/MacOS/magpie"
+      ln -s "$app/Contents/MacOS/magpie" "$out/bin/magpie"
+      cp build/darwin/magpie.icns build/darwin/Assets.car \
+        "$app/Contents/Resources/"
+      substitute build/darwin/Info.plist "$app/Contents/Info.plist" \
+        --replace-fail '@VERSION@' '${finalAttrs.version}' \
+        --replace-fail \
+          '<key>LSMinimumSystemVersion</key><string>12.0</string>' \
+          '<key>LSMinimumSystemVersion</key><string>${stdenv.hostPlatform.darwinMinVersion}</string>'
+    ''
+    + ''
+      install -Dm644 LICENSE "$out/share/licenses/${finalAttrs.pname}/LICENSE"
+    '';
+
+  # wrapGAppsHook3 only collects gappsWrapperArgs; wrapping happens below.
+  dontWrapGApps = withGui && stdenv.hostPlatform.isLinux;
+
+  postFixup =
+    lib.optionalString (withGui && stdenv.hostPlatform.isLinux) ''
+      wrapProgram "$out/bin/magpie" "''${gappsWrapperArgs[@]}" \
+        --prefix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+        --set MAGPIE_BUN ${lib.getExe bun}
+      chmod +w "$out/share/applications/magpie.desktop"
+      substituteInPlace "$out/share/applications/magpie.desktop" \
+        --replace-fail 'Exec=magpie %u' "Exec=$out/bin/magpie %u"
+    ''
+    + lib.optionalString (withGui && stdenv.hostPlatform.isDarwin) ''
+      wrapProgram "$out/Applications/magpie.app/Contents/MacOS/magpie" \
+        --set MAGPIE_BUN ${lib.getExe bun}
+      # A linker signature does not seal Info.plist or the resources.
+      /usr/bin/codesign --force --sign - "$out/Applications/magpie.app"
+    ''
+    + lib.optionalString (!withGui) ''
+      wrapProgram "$out/bin/magpie" \
+        --set MAGPIE_BUN ${lib.getExe bun} \
+        ${lib.optionalString stdenv.hostPlatform.isLinux "--prefix PATH : ${lib.makeBinPath [ xdg-utils ]}"}
+    '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Local gateway that picks the model for each AI coding agent";
+    homepage = "https://usemagpie.ai/";
+    changelog = "https://github.com/yetone/magpie/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "magpie";
+    mainDarwinApp = "magpie.app";
+    maintainers = with lib.maintainers; [ _27Aaron ];
+    platforms = with lib.platforms; darwin ++ linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1129652f47bb..0c51495d1d56 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1709,7 +1709,6 @@ mapAliases {
   MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
   magma_2_6_2 = throw "'magma_2_6_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
   magma_2_7_2 = throw "'magma_2_7_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
-  magpie = throw "'magpie' has been removed, no longer used by budgie-desktop."; # Added 2025-11-19
   maia-icon-theme = throw "'maia-icon-theme' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   mailcore2 = throw "'mailcore2' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
   mailnag = throw "mailnag has been removed because it has been marked as broken since 2022."; # Added 2025-10-12
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95a65b32c145..cea2802da7eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8763,6 +8763,8 @@ with pkgs;
     shelfMultiBand = callPackage ../applications/audio/magnetophonDSP/shelfMultiBand { };
   };
 
+  magpie-cli = callPackage ../by-name/ma/magpie/package.nix { withGui = false; };
+
   mediaelch-qt5 = callPackage ../by-name/me/mediaelch/package.nix { qtVersion = 5; };
   mediaelch-qt6 = mediaelch;
 
