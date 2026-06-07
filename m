From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] mouse-actions-gui: drop
Date: Sun, 07 Jun 2026 22:46:40 +0000
Message-ID: <529295.patch.14d99f9d242a@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/14d99f9d242a7539291c11f5209cf983f9e5659d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mouse-actions-gui is reliant on Tauri v1, which pulls in webkitgtk 4.0
and libsoup 2.4. The former has already been dropped, and the latter's
is imminent. It has been marked broken in Nixpkgs since October 2025.
---
 nixos/modules/programs/mouse-actions.nix      |  4 +-
 .../mouse-actions-gui/80-mouse-actions.rules  |  2 -
 pkgs/by-name/mo/mouse-actions-gui/package.nix | 81 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 2 insertions(+), 86 deletions(-)
 delete mode 100644 pkgs/by-name/mo/mouse-actions-gui/80-mouse-actions.rules
 delete mode 100644 pkgs/by-name/mo/mouse-actions-gui/package.nix

diff --git a/nixos/modules/programs/mouse-actions.nix b/nixos/modules/programs/mouse-actions.nix
index 3022a1059b1f..625c30308c37 100644
--- a/nixos/modules/programs/mouse-actions.nix
+++ b/nixos/modules/programs/mouse-actions.nix
@@ -17,9 +17,7 @@ in
         Note that only users in the "uinput" group will be able to use the package
       '';
     };
-    package = lib.mkPackageOption pkgs "mouse-actions" {
-      example = "mouse-actions-gui";
-    };
+    package = lib.mkPackageOption pkgs "mouse-actions" { };
     autorun = lib.mkOption {
       type = lib.types.bool;
       default = false;
diff --git a/pkgs/by-name/mo/mouse-actions-gui/80-mouse-actions.rules b/pkgs/by-name/mo/mouse-actions-gui/80-mouse-actions.rules
deleted file mode 100644
index 7d07d034c0fb..000000000000
--- a/pkgs/by-name/mo/mouse-actions-gui/80-mouse-actions.rules
+++ /dev/null
@@ -1,2 +0,0 @@
-KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput"
-KERNEL=="/dev/input/event*", SUBSYSTEM=="misc", TAG+="uaccess", OPTIONS+="static_node=uinput"
diff --git a/pkgs/by-name/mo/mouse-actions-gui/package.nix b/pkgs/by-name/mo/mouse-actions-gui/package.nix
deleted file mode 100644
index 0c284d120cce..000000000000
--- a/pkgs/by-name/mo/mouse-actions-gui/package.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-
-  npmHooks,
-  fetchNpmDeps,
-  nodejs,
-
-  rustPlatform,
-  cargo-tauri_1,
-
-  pkg-config,
-  wrapGAppsHook3,
-  libxtst,
-  libevdev,
-  udevCheckHook,
-  gtk3,
-  libsoup_2_4,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mouse-actions-gui";
-  version = "0.4.5";
-
-  src = fetchFromGitHub {
-    owner = "jersou";
-    repo = "mouse-actions";
-    tag = "v${version}";
-    hash = "sha256-44F4CdsDHuN2FuijnpfmoFy4a/eAbYOoBYijl9mOctg=";
-  };
-
-  sourceRoot = "${src.name}/config-editor";
-
-  nativeBuildInputs = [
-    npmHooks.npmConfigHook
-    nodejs
-    cargo-tauri_1.hook
-    pkg-config
-    wrapGAppsHook3
-    udevCheckHook
-  ];
-
-  buildInputs = [
-    # Base deps
-    libxtst
-    libevdev
-
-    # Tauri deps
-    gtk3
-    libsoup_2_4
-    # webkitgtk_4_0
-  ];
-
-  npmDeps = fetchNpmDeps {
-    inherit src sourceRoot;
-    hash = "sha256-amDTYAvEoDHb7+dg39+lUne0dv0M9vVe1vHoXk2agZA=";
-  };
-
-  cargoRoot = "src-tauri";
-  buildAndTestSubdir = cargoRoot;
-
-  cargoHash = "sha256-G5PQWPcPOVhq11BQIplbB3mLAGFCVm+vQ4eM4/5MFwI=";
-
-  doInstallCheck = true;
-
-  postInstall = ''
-    install -Dm644 ${./80-mouse-actions.rules} $out/etc/udev/rules.d/80-mouse-actions.rules
-  '';
-
-  meta = {
-    # webkitgtk_4_0 was removed
-    broken = true;
-    changelog = "https://github.com/jersou/mouse-actions/blob/${src.rev}/CHANGELOG.md";
-    description = "Mouse event based command executor, a mix between Easystroke and Comiz edge commands";
-    homepage = "https://github.com/jersou/mouse-actions";
-    license = lib.licenses.mit;
-    mainProgram = "mouse-actions-gui";
-    maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dde0ea124056..5306fd25f574 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1493,6 +1493,7 @@ mapAliases {
   moralerspace-hwnf = throw "moralerspace-hwnf has been removed, use moralerspace-hw instead."; # Added 2025-08-30
   moralerspace-nf = throw "moralerspace-nf has been removed, use moralerspace instead."; # Added 2025-08-30
   morty = throw "morty has been removed, as searxng removed support for it and it was unmaintained."; # Added 2025-09-26
+  mouse-actions-gui = throw "'mouse-actions-gui' has been removed as it depended on webkitgtk 4.0 and libsoup 2.4"; # Added 2026-06-07
   move-mount-beneath = throw "move-mount-beneath has been removed, it is now superseded by util-linux's mount"; # Added 2026-05-19
   moz-phab = throw "'moz-phab' has been renamed to/replaced by 'mozphab'"; # Converted to throw 2025-10-27
   mp3splt = throw "'mp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
