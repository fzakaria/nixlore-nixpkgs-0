From: "myul" <hdx0729@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magpie: init at 0.1.4972
Date: Fri, 27 Nov 2026 17:00:14 +0000
Message-ID: <594262.patch.ffdacbcf6cf9@nixpkgs.nixlore.dev>
In-Reply-To: <594262@nixpkgs.nixlore.dev>
References: <594262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594262/commits/ffdacbcf6cf990f898b020698d1fb84945624bc7
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

magpie is a local gateway that picks the model for each AI coding agent.
One expression builds the desktop application and the terminal-only
magpie-cli.

The package targets Linux. The macOS app bundle, its codesigning and the
minimum-version handling need separate work and are left to a follow-up.

pkgs.magpie used to throw after Budgie's window manager was removed. The
throw alias is removed so the name can serve this program, and the
release notes record the reuse.

The GUI uses GTK 4 and WebKitGTK 6, the default Wails backend, rather than
the GTK 3 stack upstream's release binaries link. bun is passed to the
wrapper as MAGPIE_BUN because the upstream download is a glibc binary.
Upstream leaves updates to a package manager and writes its autostart and
desktop entries through MAGPIE_EXECUTABLE, so no patch is needed.

Assisted-by: Codex CLI 0.171.0 (model DeepSeek-V4.1-Flash)
---
 doc/release-notes/rl-2705.section.md |   2 +
 pkgs/by-name/ma/magpie/package.nix   | 149 +++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix           |   1 -
 pkgs/top-level/all-packages.nix      |   2 +
 4 files changed, 153 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ma/magpie/package.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 916ff604df1b..bef5072f5da7 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -25,6 +25,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `pkgs.magpie` used to throw; it now builds [magpie](https://usemagpie.ai/), a model picker for AI coding agents. The desktop application is `magpie`, and `magpie-cli` is the same program without a GUI.
+
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
new file mode 100644
index 000000000000..cecffcba3dbe
--- /dev/null
+++ b/pkgs/by-name/ma/magpie/package.nix
@@ -0,0 +1,149 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+  webkitgtk_6_0,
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
+  version = "0.1.4972";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "yetone";
+    repo = "magpie";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Nbge/7ZHOX90jg4QmZAISWh/uQmCKvZVQ2KhQtsmi/M=";
+  };
+
+  vendorHash = "sha256-jSDYFsMfJqpI6t4gCXfUv+SzD0J6V/X0Y/Y8UDPrpoo=";
+
+  subPackages = [ "." ];
+
+  env.CGO_ENABLED = if withGui then "1" else "0";
+
+  # Upstream's Makefile adds gtk3 on Linux for older distributions; this
+  # uses the default GTK 4 / WebKitGTK 6 backend instead.
+  tags = if withGui then [ "production" ] else [ "nogui" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs =
+    lib.optionals withGui [
+      pkg-config
+      wrapGAppsHook4
+      copyDesktopItems
+    ]
+    # The GUI is wrapped by wrapGAppsHook4; the CLI needs a wrapper of its
+    # own for MAGPIE_BUN and xdg-open.
+    ++ lib.optionals (!withGui) [ makeBinaryWrapper ];
+
+  buildInputs = lib.optionals withGui [
+    gtk4
+    webkitgtk_6_0
+    # libsoup's HTTPS is the GIO TLS module. Without it the window loads
+    # local pages, then fails every remote image and request.
+    glib-networking
+  ];
+
+  # Tests need a real GUI and keychain; versionCheckHook runs the binary.
+  doCheck = false;
+
+  # The entry and icons magpie would otherwise write into $HOME on first start.
+  desktopItems = lib.optionals withGui [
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
+    lib.optionalString withGui ''
+      install -Dm644 internal/gui/icon-256.png \
+        "$out/share/icons/hicolor/256x256/apps/magpie.png"
+      install -Dm644 internal/gui/icon-1024.png \
+        "$out/share/icons/hicolor/1024x1024/apps/magpie.png"
+      install -Dm644 build/icon/magpie.svg \
+        "$out/share/icons/hicolor/scalable/apps/magpie.svg"
+    ''
+    + ''
+      install -Dm644 LICENSE "$out/share/licenses/${finalAttrs.pname}/LICENSE"
+    '';
+
+  # wrapGAppsHook4 only collects gappsWrapperArgs; wrapping happens below.
+  dontWrapGApps = withGui;
+
+  postFixup =
+    lib.optionalString withGui ''
+      wrapProgram "$out/bin/magpie" "''${gappsWrapperArgs[@]}" \
+        --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
+        --set-default MAGPIE_BUN ${lib.getExe bun} \
+        --set MAGPIE_EXECUTABLE ${placeholder "out"}/bin/magpie
+      chmod +w "$out/share/applications/magpie.desktop"
+      substituteInPlace "$out/share/applications/magpie.desktop" \
+        --replace-fail 'Exec=magpie %u' "Exec=$out/bin/magpie %u"
+    ''
+    + lib.optionalString (!withGui) ''
+      wrapProgram "$out/bin/magpie" \
+        --set-default MAGPIE_BUN ${lib.getExe bun} \
+        --set MAGPIE_EXECUTABLE ${placeholder "out"}/bin/magpie \
+        --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+    '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    # Tags also include pf-v1 through pf-v4; only vX.Y.Z is a release.
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+
+  meta = {
+    description =
+      "Pick the model each AI coding agent on your machine uses"
+      + lib.optionalString (!withGui) " (terminal build)";
+    homepage = "https://usemagpie.ai/";
+    changelog = "https://github.com/yetone/magpie/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "magpie";
+    maintainers = [ lib.maintainers.myul ];
+    # bun is a build input and the plugin runtime; it is not available on
+    # every platform this would otherwise claim.
+    platforms = lib.intersectLists lib.platforms.linux bun.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 47818725c470..508748af693b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1790,7 +1790,6 @@ mapAliases {
   MACS2 = throw "'MACS2' has been renamed to/replaced by 'macs2'"; # Converted to throw 2025-10-27
   magma_2_6_2 = throw "'magma_2_6_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
   magma_2_7_2 = throw "'magma_2_7_2' has been removed, use the latest 'magma' package instead."; # Added 2025-07-20
-  magpie = throw "'magpie' has been removed, no longer used by budgie-desktop."; # Added 2025-11-19
   maia-icon-theme = throw "'maia-icon-theme' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   mailcore2 = throw "'mailcore2' has been removed due to lack of upstream maintenance."; # Added 2025-06-09
   mailnag = throw "mailnag has been removed because it has been marked as broken since 2022."; # Added 2025-10-12
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41949a23733e..5059f20f98f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8142,6 +8142,8 @@ with pkgs;
     shelfMultiBand = callPackage ../applications/audio/magnetophonDSP/shelfMultiBand { };
   };
 
+  magpie-cli = callPackage ../by-name/ma/magpie/package.nix { withGui = false; };
+
   mediaelch-qt5 = callPackage ../by-name/me/mediaelch/package.nix { qtVersion = 5; };
   mediaelch-qt6 = mediaelch;
 
