From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-bridge: drop
Date: Sat, 16 May 2026 17:14:40 +0000
Message-ID: <521024.patch.745bbacad56d@nixpkgs.nixlore.dev>
In-Reply-To: <521024@nixpkgs.nixlore.dev>
References: <521024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521024/commits/745bbacad56d54ecd495f5694eb991f755adbea0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The src url is dead and there is no way to update since new urls not
versioned, instead they seem to just always provide the newest version under
https://download.roonlabs.net/builds/RoonBridge_linuxx64.tar.bz2

This is not compatible with nixpkgs, since it would regularily create hash mismatches.

Also the package hasn't been updated by its maintainer @lovesegfault in like 4 years.
---
 pkgs/by-name/ro/roon-bridge/package.nix | 109 ------------------------
 pkgs/top-level/aliases.nix              |   1 +
 2 files changed, 1 insertion(+), 109 deletions(-)
 delete mode 100644 pkgs/by-name/ro/roon-bridge/package.nix

diff --git a/pkgs/by-name/ro/roon-bridge/package.nix b/pkgs/by-name/ro/roon-bridge/package.nix
deleted file mode 100644
index 5f90d35812f8..000000000000
--- a/pkgs/by-name/ro/roon-bridge/package.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  alsa-lib,
-  alsa-utils,
-  autoPatchelfHook,
-  fetchurl,
-  ffmpeg,
-  lib,
-  makeWrapper,
-  openssl,
-  stdenv,
-  zlib,
-}:
-let
-  version = "1.8-1125";
-  urlVersion = builtins.replaceStrings [ "." "-" ] [ "00" "0" ] version;
-  host = stdenv.hostPlatform.system;
-  system =
-    if host == "x86_64-linux" then
-      "linuxx64"
-    else if host == "aarch64-linux" then
-      "linuxarmv8"
-    else
-      throw "Unsupported platform ${host}";
-  src = fetchurl {
-    url = "https://download.roonlabs.com/updates/stable/RoonBridge_${system}_${urlVersion}.tar.bz2";
-    hash =
-      if system == "linuxx64" then
-        "sha256-DbtKPFEz2WIoKTxP+zoehzz+BjfsLZ2ZQk/FMh+zFBM="
-      else if system == "linuxarmv8" then
-        "sha256-+przEj96R+f1z4ewETFarF4oY6tT2VW/ukSTgUBLiYk="
-      else
-        throw "Unsupported platform ${host}";
-  };
-in
-stdenv.mkDerivation {
-  pname = "roon-bridge";
-  inherit src version;
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  buildInputs = [
-    alsa-lib
-    zlib
-    (lib.getLib stdenv.cc.cc)
-  ];
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ];
-
-  installPhase =
-    let
-      fixBin = binPath: ''
-        (
-          sed -i '/ulimit/d' ${binPath}
-          sed -i 's@^SCRIPT=.*@SCRIPT="$(basename "${binPath}")"@' ${binPath}
-          wrapProgram ${binPath} \
-            --argv0 "$(basename ${binPath})" \
-            --prefix LD_LIBRARY_PATH : "${
-              lib.makeLibraryPath [
-                alsa-lib
-                ffmpeg
-                openssl
-              ]
-            }" \
-            --prefix PATH : "${
-              lib.makeBinPath [
-                alsa-utils
-                ffmpeg
-              ]
-            }"
-        )
-      '';
-    in
-    ''
-      runHook preInstall
-      mkdir -p $out
-      mv * $out
-
-      rm $out/check.sh
-      rm $out/start.sh
-      rm $out/VERSION
-
-      ${fixBin "${placeholder "out"}/Bridge/RAATServer"}
-      ${fixBin "${placeholder "out"}/Bridge/RoonBridge"}
-      ${fixBin "${placeholder "out"}/Bridge/RoonBridgeHelper"}
-
-      mkdir -p $out/bin
-      makeWrapper "$out/Bridge/RoonBridge" "$out/bin/RoonBridge" --chdir "$out"
-
-      runHook postInstall
-    '';
-
-  meta = {
-    description = "Music player for music lovers";
-    changelog = "https://community.roonlabs.com/c/roon/software-release-notes/18";
-    homepage = "https://roonlabs.com";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ lovesegfault ];
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-    ];
-    mainProgram = "RoonBridge";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0371a18b49de..f81be8d65c2a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1848,6 +1848,7 @@ mapAliases {
   rofi-emoji-wayland = throw "'rofi-emoji-wayland' has been merged into `rofi-emoji as 'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
   rofi-wayland = throw "'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
   rofi-wayland-unwrapped = throw "'rofi-wayland-unwrapped' has been merged into 'rofi-unwrapped'"; # Added 2025-09-06
+  roon-bridge = throw "'roon-bridge' has been removed from nixpkgs due to lack of maintenance"; # Added 2026-05-16
   root5 = throw "root5 has been removed from nixpkgs because it's a legacy version"; # Added 2025-07-17
   rote = throw "rote has been removed due to lack of upstream maintenance"; # Added 2025-09-10
   rott = throw "'rott' has been dropped in favor of its maintained fork 'taradino'"; # Added 2026-01-25
