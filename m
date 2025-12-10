From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] ytui-music: 2.0.0-rc1 -> 0-unstable-2025-03-03
Date: Wed, 10 Dec 2025 00:55:02 +0000
Message-ID: <469452.patch.054d8b697a40@nixpkgs.nixlore.dev>
In-Reply-To: <469452@nixpkgs.nixlore.dev>
References: <469452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469452/commits/054d8b697a4048fc00ac6787823266aac5eaa9e4
X-GitHub-Login: lafoush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sudipghimire533/ytui-music/compare/d505c018fa4b093dbd76aaadcccec289b071a989...b90293d226f6fc27835372f145e55d385112768b

Using the added updateScript

(cherry picked from commit a078decbd4b49e1a515e3289b9a5e7e40d375a57)
---
 pkgs/by-name/yt/ytui-music/package.nix | 35 +++++++++++++++++++++++---
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/yt/ytui-music/package.nix b/pkgs/by-name/yt/ytui-music/package.nix
index 9f68b9ff34dd..990b097b549d 100644
--- a/pkgs/by-name/yt/ytui-music/package.nix
+++ b/pkgs/by-name/yt/ytui-music/package.nix
@@ -8,20 +8,23 @@
   mpv,
   yt-dlp,
   makeBinaryWrapper,
+  _experimental-update-script-combinators,
+  unstableGitUpdater,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ytui-music";
-  version = "2.0.0-rc1";
+  version = "0-unstable-2025-03-03";
 
   src = fetchFromGitHub {
     owner = "sudipghimire533";
     repo = "ytui-music";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-f/23PVk4bpUCvcQ25iNI/UVXqiPBzPKWq6OohVF41p8=";
+    rev = "b90293d226f6fc27835372f145e55d385112768b";
+    hash = "sha256-pRD8ySpkJz8o7DURXG8DmBsbZV9MqVlMN63gAjYl4vc=";
   };
 
-  cargoHash = "sha256-I+ciLSMvV9EqlfA1+/IC1w7pWpj9HHF/DTfAbKw2CVM=";
+  cargoHash = "sha256-zwlg4BDHCM+KALjP929upaDpgy1mXEz5PYaVw+BhRp0=";
 
   checkFlags = [
     "--skip=tests::display_config_path"
@@ -59,11 +62,35 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (unstableGitUpdater {
+        # Since a suitable formatted tag isn't available, using branch is a better way.
+        # ref: https://github.com/NixOS/nixpkgs/issues/258033#issuecomment-1741070349
+        hardcodeZeroVersion = true;
+
+        # * "main" branch is newer than "latest" branch
+        # * "main" branch is newer than "main" tag
+        # * The "main" tag doesn't seem to be associated with commits on branches like "main" or "latest".
+        branch = "main";
+      })
+      (nix-update-script {
+        # Updating `cargoHash`
+        extraArgs = [ "--version=skip" ];
+      })
+    ];
+  };
+
   meta = {
     description = "Youtube client in terminal for music";
     homepage = "https://github.com/sudipghimire533/ytui-music";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ kashw2 ];
     mainProgram = "ytui_music";
+
+    # On Darwin, this package requires sandbox-relaxed to build.
+    # If the sandbox is enabled, `fetch-cargo-vendor-util` causes errors.
+    # This issue may be related to: https://github.com/NixOS/nixpkgs/issues/394972
+    # broken = stdenv.hostPlatform.isDarwin;
   };
 })
