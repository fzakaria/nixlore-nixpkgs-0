From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gyroflow-bin: drop; replaced by gyroflow
Date: Sun, 02 Aug 2026 14:24:18 +0000
Message-ID: <548433.patch.0e1e8daa3b18@nixpkgs.nixlore.dev>
In-Reply-To: <548433@nixpkgs.nixlore.dev>
References: <548433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548433/commits/0e1e8daa3b180203cd275f48479e60b6c633e33b
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyroflow-bin/package.nix | 49 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/gy/gyroflow-bin/package.nix

diff --git a/pkgs/by-name/gy/gyroflow-bin/package.nix b/pkgs/by-name/gy/gyroflow-bin/package.nix
deleted file mode 100644
index 5b4736bb35ad..000000000000
--- a/pkgs/by-name/gy/gyroflow-bin/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  _7zz,
-  makeWrapper,
-  gyroflow,
-  nix-update-script,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "gyroflow-bin";
-  version = "1.6.3";
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchurl {
-    url = "https://github.com/gyroflow/gyroflow/releases/download/v${finalAttrs.version}/Gyroflow-mac-universal.dmg";
-    hash = "sha256-++Jnk8Y58UENiZXeutGIchWHEIy2p0Ik6Hn3nku4ocA=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [
-    _7zz
-    makeWrapper
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    cp -r "Gyroflow v${finalAttrs.version}/Gyroflow.app" $out/Applications/
-
-    makeWrapper $out/Applications/Gyroflow.app/Contents/MacOS/gyroflow $out/bin/gyroflow
-
-    runHook postInstall
-  '';
-
-  meta = gyroflow.meta // {
-    description = "Advanced gyro-based video stabilization tool (pre-built macOS binary)";
-    maintainers = with lib.maintainers; [ Br1ght0ne ];
-    mainProgram = "gyroflow";
-    platforms = lib.platforms.darwin;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-
-  passthru.updateScript = nix-update-script { };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9c389502b95d..9e05954c49bf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1060,6 +1060,7 @@ mapAliases {
   gutenprintBin = gutenprint-bin; # Added 2025-08-21
   gwrap = warnAlias "The 'gwrap' alias has been removed. The correct name of the package is 'g-wrap'" g-wrap; # Added 2026-01-25
   gxneur = throw "'gxneur' has been removed due to lack of maintenance and reliance on gnome2 and 2to3."; # Added 2025-08-17
+  gyroflow-bin = warnAlias "'gyroflow-bin' has been replaced by 'gyroflow'" gyroflow; # Added 2026-08-02
   hacpack = throw "hacpack has been removed from nixpkgs, as it has been taken down upstream"; # Added 2025-09-26
   harmony-music = throw "harmony-music is unmaintained and has been removed"; # Added 2025-08-26
   hasmail = throw "'hasmail' has been removed, as the GTK 2 project is no longer maintained upstream."; # Added 2026-05-22
