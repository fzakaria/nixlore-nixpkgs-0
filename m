From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] raycast-beta: remove
Date: Sun, 23 Aug 2026 21:45:37 +0000
Message-ID: <555865.patch.abc7e7b00b42@nixpkgs.nixlore.dev>
In-Reply-To: <555865@nixpkgs.nixlore.dev>
References: <555865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555865/commits/abc7e7b00b42551dda67f39e4575f1fd7ff3ae0c
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raycast 2.0 replaces the beta channel

https://www.raycast.com/new
---
 pkgs/by-name/ra/raycast-beta/package.nix | 82 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 82 deletions(-)
 delete mode 100644 pkgs/by-name/ra/raycast-beta/package.nix

diff --git a/pkgs/by-name/ra/raycast-beta/package.nix b/pkgs/by-name/ra/raycast-beta/package.nix
deleted file mode 100644
index 9f624a65edf6..000000000000
--- a/pkgs/by-name/ra/raycast-beta/package.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  writeShellApplication,
-  cacert,
-  curl,
-  openssl,
-  undmg,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "raycast-beta";
-  version = "0.71.5.0";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src =
-    {
-      aarch64-darwin = fetchurl {
-        name = "Raycast_Beta.dmg";
-        url = "https://x-r2.raycast-releases.com/Raycast_Beta_0.71.5.0_7520eff523_arm64.dmg";
-        hash = "sha256-KveiWuyeNuMGwDAeyPMqUxMzFTei23NnEOBVL5HKXMk=";
-      };
-    }
-    .${stdenvNoCC.system} or (throw "raycast-beta: ${stdenvNoCC.system} is unsupported.");
-
-  dontPatch = true;
-  dontConfigure = true;
-  dontBuild = true;
-  dontFixup = true;
-
-  nativeBuildInputs = [ undmg ];
-
-  sourceRoot = "Raycast Beta.app";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/Applications/Raycast Beta.app"
-    cp -R . "$out/Applications/Raycast Beta.app"
-    mkdir -p "$out/bin"
-    ln -s "$out/Applications/Raycast Beta.app/Contents/MacOS/Raycast Beta" "$out/bin/raycast-beta"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = lib.getExe (writeShellApplication {
-    name = "raycast-beta-update-script";
-    runtimeInputs = [
-      cacert
-      curl
-      openssl
-    ];
-    text = ''
-      url=$(curl --silent "https://www.raycast.com/new" | grep -o 'https://x-r2\.raycast-releases\.com/Raycast_Beta_[^"]*_arm64\.dmg' | head -n1)
-      version=$(echo "$url" | sed -E 's|.*/Raycast_Beta_([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+)_[^/]+_arm64\.dmg|\1|')
-      hash="sha256-$(curl -sL "$url" | openssl dgst -sha256 -binary | openssl base64)"
-
-      sed -i -E \
-        -e 's|(version = )"[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+";|\1"'"$version"'";|' \
-        -e 's|url = "https://x-r2\.raycast-releases\.com/Raycast_Beta_[^"]*_arm64\.dmg";|url = "'"$url"'";|' \
-        -e 's|(hash = )"sha256-[A-Za-z0-9+/]+=";|\1"'"$hash"'";|' \
-        ./pkgs/by-name/ra/raycast-beta/package.nix
-    '';
-  });
-
-  meta = {
-    description = "Control your tools with a few keystrokes - beta release";
-    homepage = "https://raycast.app/new";
-    changelog = "https://www.raycast.com/changelog/macos-beta";
-    license = lib.licenses.unfree;
-    mainProgram = "raycast-beta";
-    maintainers = with lib.maintainers; [
-      _4evy
-      Br1ght0ne
-    ];
-    platforms = [ "aarch64-darwin" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c4ba34aa88ff..b9735c04d9b2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2142,6 +2142,7 @@ mapAliases {
   rambox-pro = throw "'rambox-pro' has been renamed to/replaced by 'rambox'"; # Converted to throw 2025-10-27
   rapidjson-unstable = throw "'rapidjson-unstable' has been renamed to/replaced by 'rapidjson'"; # Converted to throw 2025-10-27
   rar2fs = throw "'rar2fs' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # Added 2026-05-19
+  raycast-beta = throw "'raycast-beta' has been removed because Raycast 2.0 is out of beta. Use 'raycast' instead."; # Added 2026-08-24
   react-static = throw "'react-static' has been removed due to lack of maintenance upstream"; # Added 2025-11-04
   recurseIntoAttrs = warnAlias "'recurseIntoAttrs' has been removed from pkgs, use `lib.recurseIntoAttrs` instead" lib.recurseIntoAttrs; # Added 2025-10-30
   redict = throw "'redict' has been removed due to lack of nixpkgs maintenance and a slow upstream development pace. Consider using 'valkey'."; # Added 2025-10-16
