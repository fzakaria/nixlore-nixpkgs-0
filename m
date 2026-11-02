From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] balatro-mod-manager: drop
Date: Mon, 02 Nov 2026 10:11:54 +0000
Message-ID: <582176.patch.46763169b656@nixpkgs.nixlore.dev>
In-Reply-To: <582176@nixpkgs.nixlore.dev>
References: <582176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582176/commits/46763169b6563f39bc511d9a77e27dc235651592
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discontinued and project archived as of Sep 29, 2026

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 .../ba/balatro-mod-manager/package.nix        | 110 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 2 files changed, 1 insertion(+), 110 deletions(-)
 delete mode 100644 pkgs/by-name/ba/balatro-mod-manager/package.nix

diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
deleted file mode 100644
index b28fee43309c..000000000000
--- a/pkgs/by-name/ba/balatro-mod-manager/package.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  glib,
-  gtk3,
-  webkitgtk_4_1,
-  bun,
-  cargo-tauri,
-  writableTmpDirAsHomeHook,
-  nodejs,
-  wrapGAppsHook4,
-}:
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "balatro-mod-manager";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    owner = "skyline69";
-    repo = "balatro-mod-manager";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-cazd6Cns87cjwBORQIsAD5rBes7eTGCAz7bytZO+TsQ=";
-  };
-
-  nodeModules = stdenv.mkDerivation {
-    pname = "${finalAttrs.pname}-node_modules";
-    inherit (finalAttrs) version src;
-
-    nativeBuildInputs = [
-      bun
-      writableTmpDirAsHomeHook
-    ];
-
-    dontConfigure = true;
-
-    buildPhase = ''
-      runHook preBuild
-      bun install --frozen-lockfile --allow-scripts --no-progress
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r node_modules $out/node_modules
-      runHook postInstall
-    '';
-
-    outputHashMode = "recursive";
-    outputHashAlgo = "sha256";
-    outputHash =
-      {
-        x86_64-linux = "sha256-SQCF05uuJg16Il7SvCXlzkm64wJyPfNzVqfgDj7YldI=";
-        aarch64-linux = "sha256-YobKPWe+0StlyJkYEeUmNzYAinGwR042HWpdwWOCt6Q=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
-  };
-
-  cargoHash = "sha256-m27OdD+hpj1fGiTbe9VmdY+2EFBZKJ3o/4WMdpCpRSw=";
-
-  dontUseCargoParallelTests = true;
-  checkFlags = [
-    # skip tests that depend on networking
-    "--skip paging_stops_when_cursor_is_none"
-    "--skip apply_changed_updates_and_deletes"
-    # skip tests that looks for CA certificates
-    "--skip test_is_installed_with_no_dir"
-    "--skip test_mod_installer_new"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    cargo-tauri.hook
-    bun
-    wrapGAppsHook4
-    nodejs
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    webkitgtk_4_1
-  ];
-
-  postPatch = ''
-    cp -r ${finalAttrs.nodeModules}/node_modules .
-    chmod -R +w node_modules
-    patchShebangs --build node_modules
-  '';
-
-  postInstall = ''
-    for size in 32 128 512; do
-      install -Dm644 src-tauri/icons/"$size"x"$size".png $out/share/icons/hicolor/"$size"x"$size"/apps/balatro-mod-manager.png
-    done
-  '';
-
-  meta = {
-    description = "A mod manager for the game Balatro";
-    homepage = "https://balatro-mod-manager.dasguney.com/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.intersectLists lib.platforms.linux (lib.platforms.x86_64 ++ lib.platforms.aarch64);
-    maintainers = with lib.maintainers; [
-      mhdask
-      ryand56
-    ];
-    mainProgram = "BMM";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cfdd153165d2..27cc0b823079 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -398,6 +398,7 @@ mapAliases {
   b43FirmwareCutter = warnAlias "'b43FirmwareCutter' has been renamed to 'b43-fwcutter'" b43-fwcutter; # Added 2026-02-08
   backlight-auto = throw "'backlight-auto' has been removed as it relies on Zig 0.12 which has been dropped."; # Added 2025-08-22
   badtouch = throw "'badtouch' has been renamed to/replaced by 'authoscope'"; # Converted to throw 2025-10-27
+  balatro-mod-manager = throw "'balatro-mod-manager' has been removed as it was discontinued"; # Added 2026-11-02
   banana-vera = throw "'banana-vera' has been removed as it relies on python3.10"; # Added 2026-02-09
   bandwidth = throw "'bandwidth' has been removed due to lack of maintenance"; # Added 2025-09-01
   banking = saldo; # Added 2025-08-29
