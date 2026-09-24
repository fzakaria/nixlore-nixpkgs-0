From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] motrix-next: drop
Date: Thu, 24 Sep 2026 17:29:58 +0000
Message-ID: <566586.patch.829846830b38@nixpkgs.nixlore.dev>
In-Reply-To: <566586@nixpkgs.nixlore.dev>
References: <566586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566586/commits/829846830b386ca3a511c65696a82e19758dc6c3
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mo/motrix-next/fix-copy-path.patch        |  13 --
 pkgs/by-name/mo/motrix-next/package.nix       | 131 ------------------
 pkgs/by-name/ra/rayburst/package.nix          |   4 +-
 pkgs/top-level/aliases.nix                    |   1 +
 4 files changed, 4 insertions(+), 145 deletions(-)
 delete mode 100644 pkgs/by-name/mo/motrix-next/fix-copy-path.patch
 delete mode 100644 pkgs/by-name/mo/motrix-next/package.nix

diff --git a/pkgs/by-name/mo/motrix-next/fix-copy-path.patch b/pkgs/by-name/mo/motrix-next/fix-copy-path.patch
deleted file mode 100644
index 8e04ce200967..000000000000
--- a/pkgs/by-name/mo/motrix-next/fix-copy-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/scripts/build-native-messaging-launcher.mjs b/scripts/build-native-messaging-launcher.mjs
-index e80f6137fd..1cecabafb6 100644
---- a/scripts/build-native-messaging-launcher.mjs
-+++ b/scripts/build-native-messaging-launcher.mjs
-@@ -26,7 +26,7 @@
- 
- execFileSync('cargo', cargoArgs, { cwd: tauriDir, stdio: 'inherit' })
- 
--const source = join(tauriDir, 'target', targetTriple, 'release', binaryName)
-+const source = join(root, 'target', targetTriple, 'release', binaryName)
- const destination = join(
-   tauriDir,
-   'generated-binaries',
diff --git a/pkgs/by-name/mo/motrix-next/package.nix b/pkgs/by-name/mo/motrix-next/package.nix
deleted file mode 100644
index a31d6ba9004d..000000000000
--- a/pkgs/by-name/mo/motrix-next/package.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  cargo-tauri,
-  pnpm_11,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  nodejs,
-  pkg-config,
-  jq,
-  moreutils,
-  glib-networking,
-  openssl,
-  webkitgtk_4_1,
-  libayatana-appindicator,
-  wrapGAppsHook4,
-  desktop-file-utils,
-  xdg-utils,
-  nix-update-script,
-}:
-let
-  pnpm = pnpm_11;
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "motrix-next";
-  version = "3.9.8";
-
-  src = fetchFromGitHub {
-    owner = "AnInsomniacy";
-    repo = "motrix-next";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Xg8atHZfz0qiVMyxJGzUhxkfJxxC6bkEMxXM/KOE1Tg=";
-  };
-
-  cargoHash = "sha256-ebwJq2r7Akz8f01dtMglMPpaDs7KRqS74/TU2ypU1hw=";
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      ;
-    inherit pnpm;
-    hash = "sha256-niT70XdE31nZhPU+053Er5mO1XpoVI51B2jrMR2SqJ4=";
-    fetcherVersion = 4;
-  };
-
-  nativeBuildInputs = [
-    cargo-tauri.hook
-
-    pnpmConfigHook
-    pnpm
-    nodejs
-
-    pkg-config
-    jq
-    moreutils
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
-
-  patches = [ ./fix-copy-path.patch ];
-
-  # we don't want to wrap aria2c
-  dontWrapGApps = true;
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    glib-networking
-    openssl
-    webkitgtk_4_1
-    libayatana-appindicator
-  ];
-
-  cargoRoot = "src-tauri";
-  buildAndTestSubdir = finalAttrs.cargoRoot;
-
-  # Some tests on macOS attempt to retrieve system settings, such as the default browser and system proxy.
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  tauriBuildFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--no-sign" ];
-
-  # Deactivate the upstream update mechanism
-  postPatch = ''
-    jq '
-      .bundle.createUpdaterArtifacts = false |
-      .plugins.updater = {"active": false, "pubkey": "", "endpoints": []}
-    ' \
-    src-tauri/tauri.conf.json | sponge src-tauri/tauri.conf.json
-  '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libayatana-appindicator
-        ]
-      }
-      --suffix PATH : ${
-        lib.makeBinPath [
-          desktop-file-utils
-          xdg-utils
-        ]
-      }
-      # Tricky way to make the protocol handler desktop file point to the wrapper
-      --set-default APPIMAGE motrix-next
-    )
-    wrapGApp $out/bin/motrix-next
-  '';
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
-
-  meta = {
-    description = "Full-featured download manager, rebuilt from scratch with Tauri 2, Vue 3, and Rust";
-    homepage = "https://github.com/AnInsomniacy/motrix-next";
-    changelog = "https://github.com/AnInsomniacy/motrix-next/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      mit
-      gpl2Plus
-    ];
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      # ships an upstream-provided aria2c binary (statically linked, max connections increased)
-      # source for this binary: https://github.com/AnInsomniacy/aria2-builder
-      binaryNativeCode
-    ];
-    maintainers = with lib.maintainers; [ ccicnce113424 ];
-    mainProgram = "motrix-next";
-    platforms = with lib.platforms; linux ++ darwin;
-  };
-})
diff --git a/pkgs/by-name/ra/rayburst/package.nix b/pkgs/by-name/ra/rayburst/package.nix
index 28df4ba1c1af..02a6e1709f70 100644
--- a/pkgs/by-name/ra/rayburst/package.nix
+++ b/pkgs/by-name/ra/rayburst/package.nix
@@ -15,6 +15,7 @@
   openssl,
   webkitgtk_4_1,
   libayatana-appindicator,
+  actool,
   wrapGAppsHook4,
   desktop-file-utils,
   xdg-utils,
@@ -58,7 +59,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     jq
     moreutils
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ actool ];
 
   # we don't want to wrap aria2c
   dontWrapGApps = true;
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b4a8d28b051d..06d330c10438 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1778,6 +1778,7 @@ mapAliases {
   moralerspace-hwnf = throw "moralerspace-hwnf has been removed, use moralerspace-hw instead."; # Added 2025-08-30
   moralerspace-nf = throw "moralerspace-nf has been removed, use moralerspace instead."; # Added 2025-08-30
   morty = throw "morty has been removed, as searxng removed support for it and it was unmaintained."; # Added 2025-09-26
+  motrix-next = throw "motrix-next has been renamed to rayburst, no tasks or history will be migrated"; # Added 2026-09-24
   mouse-actions-gui = throw "'mouse-actions-gui' has been removed as it depended on webkitgtk 4.0 and libsoup 2.4"; # Added 2026-06-07
   move-mount-beneath = throw "move-mount-beneath has been removed, it is now superseded by util-linux's mount"; # Added 2026-05-19
   moz-phab = throw "'moz-phab' has been renamed to/replaced by 'mozphab'"; # Converted to throw 2025-10-27
