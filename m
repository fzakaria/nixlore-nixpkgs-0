From: "Superredstone" <patrickcanal3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rufin: 0.18.0 -> 0.19.0 and move to rufin organization
Date: Thu, 19 Nov 2026 20:00:14 +0000
Message-ID: <590574.patch.7f975f61452e@nixpkgs.nixlore.dev>
In-Reply-To: <590574@nixpkgs.nixlore.dev>
References: <590574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590574/commits/7f975f61452ea8059484380f927e637adf059a85
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rufin/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ru/rufin/package.nix b/pkgs/by-name/ru/rufin/package.nix
index 2a4bf722a489..e2f5eaf5d3b3 100644
--- a/pkgs/by-name/ru/rufin/package.nix
+++ b/pkgs/by-name/ru/rufin/package.nix
@@ -22,20 +22,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rufin";
-  version = "0.18.0";
+  version = "0.19.0";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "screwys";
-    repo = "Rufin";
+    owner = "rufin-app";
+    repo = "rufin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O/6wvmFnD3lFWu4Mwtdo8Yn8Yxrw2dTDG7tTQTQZHDc=";
+    hash = "sha256-D48uJ9u9uVpHfYHv4TNIqRwRrdUQYJL0dJcbWURZnPo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-fY/MiFJw9V9ZR/UZ+xy53Z+HA8HeZM1ZVYkdegnLcyE=";
+    hash = "sha256-+TGh4/0r+BPw9LJpB/qOJekv2j7jkYjbjM9MYw9KpW4=";
   };
 
   strictDeps = true;
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postInstall = ''
-    substituteInPlace "$out/share/applications/io.github.screwys.Rufin.desktop" \
+    substituteInPlace "$out/share/applications/app.rufin.rufin.desktop" \
       --replace-fail "Exec=rufin" "Exec=$out/bin/rufin"
   '';
 
@@ -91,8 +91,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Native music player for Jellyfin, Navidrome/OpenSubsonic, Plex, and Emby servers;  local folders,  WebDAV including a direct Nextcloud browser login path, Samba and NAS shares";
-    homepage = "https://github.com/screwys/Rufin";
-    changelog = "https://github.com/screwys/Rufin/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/rufin-app/rufin";
+    changelog = "https://github.com/rufin-app/rufin/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       screwys
