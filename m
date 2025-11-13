From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ytui-music: restore using SemVer in version format
Date: Thu, 13 Nov 2025 16:38:41 +0000
Message-ID: <461301.patch.ab96539e5b00@nixpkgs.nixlore.dev>
In-Reply-To: <461301@nixpkgs.nixlore.dev>
References: <461301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461301/commits/ab96539e5b00c8781b799bacb1e446e6f301713e
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test the updater behavior, revert version updates temporarily.
---
 pkgs/by-name/yt/ytui-music/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/yt/ytui-music/package.nix b/pkgs/by-name/yt/ytui-music/package.nix
index 990b097b549d..0851ee4181c0 100644
--- a/pkgs/by-name/yt/ytui-music/package.nix
+++ b/pkgs/by-name/yt/ytui-music/package.nix
@@ -15,13 +15,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ytui-music";
-  version = "0-unstable-2025-03-03";
+  version = "2.0.0-rc1";
 
   src = fetchFromGitHub {
     owner = "sudipghimire533";
     repo = "ytui-music";
-    rev = "b90293d226f6fc27835372f145e55d385112768b";
-    hash = "sha256-pRD8ySpkJz8o7DURXG8DmBsbZV9MqVlMN63gAjYl4vc=";
+    rev = "d505c018fa4b093dbd76aaadcccec289b071a989";
+    hash = "sha256-f/23PVk4bpUCvcQ25iNI/UVXqiPBzPKWq6OohVF41p8=";
   };
 
   cargoHash = "sha256-zwlg4BDHCM+KALjP929upaDpgy1mXEz5PYaVw+BhRp0=";
@@ -65,9 +65,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru = {
     updateScript = _experimental-update-script-combinators.sequence [
       (unstableGitUpdater {
-        # Since a suitable formatted tag isn't available, using branch is a better way.
-        # ref: https://github.com/NixOS/nixpkgs/issues/258033#issuecomment-1741070349
-        hardcodeZeroVersion = true;
+        tagFormat = "v[0-9]*";
+        tagPrefix = "v";
 
         # * "main" branch is newer than "latest" branch
         # * "main" branch is newer than "main" tag
