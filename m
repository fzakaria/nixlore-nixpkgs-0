From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heroic-unwrapped: fix notification name and icon
Date: Sat, 24 Oct 2026 01:01:17 +0000
Message-ID: <578110.patch.b1a3c3ba35c3@nixpkgs.nixlore.dev>
In-Reply-To: <578110@nixpkgs.nixlore.dev>
References: <578110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578110/commits/b1a3c3ba35c318c80b8a4d138ff980d8a56cb7cd
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../he/heroic-unwrapped/fix-notification-name.patch   | 11 +++++++++++
 pkgs/by-name/he/heroic-unwrapped/package.nix          |  7 +++++--
 2 files changed, 16 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/he/heroic-unwrapped/fix-notification-name.patch

diff --git a/pkgs/by-name/he/heroic-unwrapped/fix-notification-name.patch b/pkgs/by-name/he/heroic-unwrapped/fix-notification-name.patch
new file mode 100644
index 000000000000..c7de9845ff35
--- /dev/null
+++ b/pkgs/by-name/he/heroic-unwrapped/fix-notification-name.patch
@@ -0,0 +1,11 @@
+--- a/src/backend/main.ts
++++ b/src/backend/main.ts
+@@ -341,6 +341,8 @@
+     // try to fix notification app name on windows
+     if (isWindows) {
+       app.setAppUserModelId('Heroic Games Launcher')
++    } else if (isLinux) {
++      app.setName('Heroic Games Launcher')
+     }
+ 
+     runOnceWhenOnline(async () => {
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 892ee51ae15d..badc3a3636f8 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Make Heroic create Steam shortcuts (to non-steam games) with the correct path to heroic.
     ./fix-non-steam-shortcuts.patch
+    ./fix-notification-name.patch
   ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
@@ -76,7 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm --offline electron-builder \
       --dir \
       -c.electronDist=${electron.dist} \
-      -c.electronVersion=${electron.version}
+      -c.electronVersion=${electron.version} \
+      -c.extraMetadata.desktopName=com.heroicgameslauncher.hgl.desktop
 
     runHook postBuild
   '';
@@ -126,7 +128,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -D "flatpak/com.heroicgameslauncher.hgl.desktop" "$out/share/applications/com.heroicgameslauncher.hgl.desktop"
     install -D "src/frontend/assets/heroic-icon.svg" "$out/share/icons/hicolor/scalable/apps/com.heroicgameslauncher.hgl.svg"
     substituteInPlace "$out/share/applications/com.heroicgameslauncher.hgl.desktop" \
-      --replace-fail "Exec=heroic-run" "Exec=heroic"
+      --replace-fail "Exec=heroic-run" "Exec=heroic" \
+      --replace-fail "StartupWMClass=heroic" "StartupWMClass=com.heroicgameslauncher.hgl"
 
     runHook postInstall
   '';
