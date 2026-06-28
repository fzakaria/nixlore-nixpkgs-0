From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pear-desktop: 3.11.0 -> 3.12.0
Date: Sun, 28 Jun 2026 17:46:33 +0000
Message-ID: <536379.patch.84347856e6e4@nixpkgs.nixlore.dev>
In-Reply-To: <536379@nixpkgs.nixlore.dev>
References: <536379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536379/commits/84347856e6e42525e5d5590cf8b5fa62fd6de084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pear-devs/pear-desktop/compare/v3.11.0...v3.12.0

Changelog: https://github.com/pear-devs/pear-desktop/blob/master/changelog.md#v3120
---
 .../fix-mpris-desktop-entry.patch             | 10 ++++----
 pkgs/by-name/pe/pear-desktop/package.nix      | 24 +++++++++----------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/pe/pear-desktop/fix-mpris-desktop-entry.patch b/pkgs/by-name/pe/pear-desktop/fix-mpris-desktop-entry.patch
index acbd952069eb..0d3cf885a781 100644
--- a/pkgs/by-name/pe/pear-desktop/fix-mpris-desktop-entry.patch
+++ b/pkgs/by-name/pe/pear-desktop/fix-mpris-desktop-entry.patch
@@ -1,13 +1,13 @@
 diff --git a/src/plugins/shortcuts/mpris.ts b/src/plugins/shortcuts/mpris.ts
-index 93cb40f9..ad0bede3 100644
+index 064a1187..6b9ef7d8 100644
 --- a/src/plugins/shortcuts/mpris.ts
 +++ b/src/plugins/shortcuts/mpris.ts
-@@ -79,7 +79,7 @@ function setupMPRIS() {
-   instance.canQuit = false;
+@@ -74,7 +74,7 @@ function setupMPRIS() {
    instance.canUsePlayerControls = true;
    instance.supportedUriSchemes = ['http', 'https'];
--  instance.desktopEntry = 'youtube-music';
-+  instance.desktopEntry = 'com.github.th_ch.youtube_music';
+   instance.desktopEntry =
+-    '\u0079\u006f\u0075\u0074\u0075\u0062\u0065\u002d\u006d\u0075\u0073\u0069\u0063';
++    'com.github.th-ch.\u0079\u006f\u0075\u0074\u0075\u0062\u0065\u002d\u006d\u0075\u0073\u0069\u0063';
    return instance;
  }
  
diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
index 902c753439a0..06fa70cc0950 100644
--- a/pkgs/by-name/pe/pear-desktop/package.nix
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -4,11 +4,11 @@
   fetchFromGitHub,
   makeWrapper,
   actool,
-  electron,
+  electron_42,
   python3,
   copyDesktopItems,
   nodejs,
-  pnpm_10,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   makeDesktopItem,
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pear-desktop";
-  version = "3.11.0";
+  version = "3.12.0";
 
   src = fetchFromGitHub {
     owner = "pear-devs";
     repo = "pear-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M8YFpeauM55fpNyHSGQm8iZieV0oWqOieVThhglKKPE=";
+    hash = "sha256-RSQPwsED3YK5VScVAXH3f8Lz74v1b2448gro1Vo22hg=";
   };
 
   patches = [
@@ -32,9 +32,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
+    pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-BNvAGM9ECtptDwxWsmJVq82Bky1AxslYt51FyvOBEvs=";
+    hash = "sha256-y4eLjikf9X/682RdK0ZvW7+GR1Ei82UJ5SVop09B9wg=";
   };
 
   nativeBuildInputs = [
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     nodejs
     pnpmConfigHook
-    pnpm_10
+    pnpm_11
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ actool ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ copyDesktopItems ];
@@ -52,22 +52,22 @@ stdenv.mkDerivation (finalAttrs: {
   postBuild = ''
     pnpm build
 
-    cp -r ${electron.dist} electron-dist
+    cp -r ${electron_42.dist} electron-dist
     chmod -R u+w electron-dist
 
     ./node_modules/.bin/electron-builder \
       --dir \
       -c.electronDist=electron-dist \
-      -c.electronVersion=${electron.version}
+      -c.electronVersion=${electron_42.version}
   '';
 
   desktopItems = [
     (makeDesktopItem {
-      name = "com.github.th_ch.youtube_music";
+      name = "com.github.th-ch.youtube-music";
       exec = "pear-desktop %u";
       icon = "pear-desktop";
       desktopName = "Pear Desktop";
-      startupWMClass = "com.github.th_ch.youtube_music";
+      startupWMClass = "com.github.th-ch.youtube-music";
       categories = [ "AudioVideo" ];
     })
   ];
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    makeWrapper ${electron}/bin/electron $out/bin/pear-desktop \
+    makeWrapper ${electron_42}/bin/electron $out/bin/pear-desktop \
       --add-flags $out/share/pear-desktop/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
