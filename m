From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] diffuse: move env variable(s) into env for structuredAttrs
Date: Sat, 14 Feb 2026 12:44:14 +0000
Message-ID: <490379.patch.6afc86823947@nixpkgs.nixlore.dev>
In-Reply-To: <490379@nixpkgs.nixlore.dev>
References: <490379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490379/commits/6afc8682394741381bb9d7657f22d08d5aab3ddc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffuse/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diffuse/package.nix b/pkgs/by-name/di/diffuse/package.nix
index 8b5bf717ac97..d241ed6d1cf0 100644
--- a/pkgs/by-name/di/diffuse/package.nix
+++ b/pkgs/by-name/di/diffuse/package.nix
@@ -58,7 +58,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   # to avoid running gtk-update-icon-cache, update-desktop-database and glib-compile-schemas
-  DESTDIR = "/";
+  env.DESTDIR = "/";
 
   makeWrapperArgs = [
     "--prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share"
