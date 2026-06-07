From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] xplorer: drop
Date: Sun, 07 Jun 2026 22:46:42 +0000
Message-ID: <529295.patch.27a1416e735b@nixpkgs.nixlore.dev>
In-Reply-To: <529295@nixpkgs.nixlore.dev>
References: <529295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529295/commits/27a1416e735b7aa6e07f659d177da980515ff383
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xplorer as-is is currently dependent on webkitgtk 4.0 and libsoup 2.4
(the former of which is dropped and the latter which will soon be) via
Tauri v1, and has been marked broken since October 2025. It is also
unmaintained in Nixpkgs. There is an experimental rewrite using Tauri v2
upstream, but it exhibits some odd behavior and we have elected not to
repackage it. Someone may elect to resurrect this package using that
rewrite in the future.
---
 pkgs/by-name/xp/xplorer/package.nix | 98 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 98 deletions(-)
 delete mode 100644 pkgs/by-name/xp/xplorer/package.nix

diff --git a/pkgs/by-name/xp/xplorer/package.nix b/pkgs/by-name/xp/xplorer/package.nix
deleted file mode 100644
index d61102e6fe8d..000000000000
--- a/pkgs/by-name/xp/xplorer/package.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  cmake,
-  dbus,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  freetype,
-  gtk3,
-  libsoup_2_4,
-  stdenvNoCC,
-  yarnConfigHook,
-  yarnBuildHook,
-  nodejs,
-  openssl,
-  pkg-config,
-  rustPlatform,
-}:
-
-let
-
-  pname = "xplorer";
-  version = "unstable-2023-03-19";
-
-  src = fetchFromGitHub {
-    owner = "kimlimjustin";
-    repo = "xplorer";
-    rev = "8d69a281cbceda277958796cb6b77669fb062ee3";
-    sha256 = "sha256-VFRdkSfe2mERaYYtZlg9dvH1loGWVBGwiTRj4AoNEAo=";
-  };
-
-  frontend-build = stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit version src;
-    pname = "xplorer-ui";
-
-    offlineCache = fetchYarnDeps {
-      yarnLock = src + "/yarn.lock";
-      sha256 = "sha256-H37vD0GTSsWV5UH7C6UANDWnExTGh8yqajLn3y7P2T8=";
-    };
-    nativeBuildInputs = [
-      yarnConfigHook
-      yarnBuildHook
-      nodejs
-    ];
-    yarnBuildScript = "prebuild";
-    installPhase = ''
-      cp -r out $out
-    '';
-  });
-in
-
-rustPlatform.buildRustPackage {
-  inherit version src pname;
-
-  sourceRoot = "${src.name}/src-tauri";
-
-  cargoHash = "sha256-D7qgmxDYQEgOkEYKDSLA875bXeTKDvAntF7kB4esn24=";
-
-  # copy the frontend static resources to final build directory
-  # Also modify tauri.conf.json so that it expects the resources at the new location
-  postPatch = ''
-    mkdir -p frontend-build
-    cp -R ${frontend-build}/src frontend-build
-
-    substituteInPlace tauri.conf.json --replace '"distDir": "../out/src",' '"distDir": "frontend-build/src",'
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    dbus
-    openssl
-    freetype
-    libsoup_2_4
-    gtk3
-    # webkitgtk_4_0
-  ];
-
-  checkFlags = [
-    # tries to mutate the parent directory
-    "--skip=test_file_operation"
-  ];
-
-  postInstall = ''
-    mv $out/bin/app $out/bin/xplorer
-  '';
-
-  meta = {
-    # webkitgtk_4_0 was removed
-    broken = true;
-    description = "Customizable, modern file manager";
-    homepage = "https://xplorer.space";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    mainProgram = "xplorer";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 481a736ce857..91fe4a01669c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2677,6 +2677,7 @@ mapAliases {
   xow_dongle-firmware = throw "'xow_dongle-firmware' has been renamed to/replaced by 'xone-dongle-firmware'"; # Added 2025-12-30
   xp-pen-deco-01-v2-driver = warnAlias "'xp-pen-deco-01-v2-driver' has been replaced by 'xppen_4'. Consider using it with 'programs.xppen' module." xppen_4; # Added 2026-02-02
   xp-pen-g430-driver = warnAlias "'xp-pen-g430-driver' has been replaced by 'xppen_3'. Consider using it with 'programs.xppen' module." xppen_3; # Added 2026-02-02
+  xplorer = throw "'xplorer' has been removed as was unmaintained in Nixpkgs and needed upgrading to the experimental Tauri v2 rewrite, as the old version depended on webkitgtk 4.0"; # Added 2026-06-07
   xsw = throw "'xsw' has been removed due to lack of upstream maintenance"; # Added 2025-08-22
   xsynth-dssi = throw "'xsynth-dssi' was removed due to lack of upstream maintenance and relying on gtk2"; # Added 2025-12-02
   xtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
