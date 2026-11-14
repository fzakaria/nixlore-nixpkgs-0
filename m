From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] bulky: 4.2 -> 4.3
Date: Sat, 14 Nov 2026 08:37:40 +0000
Message-ID: <588021.patch.2b0967ce40e6@nixpkgs.nixlore.dev>
In-Reply-To: <588021@nixpkgs.nixlore.dev>
References: <588021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588021/commits/2b0967ce40e63f0f5c7d37094a75b9df65f3b206
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/bulky/compare/4.2...4.3
---
 pkgs/by-name/bu/bulky/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/bulky/package.nix b/pkgs/by-name/bu/bulky/package.nix
index 9ff7145e46a3..3b04752bb880 100644
--- a/pkgs/by-name/bu/bulky/package.nix
+++ b/pkgs/by-name/bu/bulky/package.nix
@@ -9,19 +9,19 @@
   gettext,
   gtk3,
   glib,
-  common-licenses,
+  xapp,
   xapp-symbolic-icons,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bulky";
-  version = "4.2";
+  version = "4.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "bulky";
     tag = finalAttrs.version;
-    hash = "sha256-rUQ4GN8Pj7dXLbQBt99RmFk4rs+mFL/1taFJiTTVC2A=";
+    hash = "sha256-tEOB5K++yeDpGuV/HMVfB5XKq0O9U4OuaP3dsj2s2/Q=";
   };
 
   nativeBuildInputs = [
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     (python3.withPackages (
       p: with p; [
         pygobject3
+        python-xapp
         setproctitle
         unidecode
       ]
@@ -42,13 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
     gsettings-desktop-schemas
     gtk3
     glib
+    xapp
   ];
 
   postPatch = ''
     substituteInPlace usr/lib/bulky/bulky.py \
       --replace-fail "/usr/share/locale" "$out/share/locale" \
       --replace-fail /usr/share/bulky "$out/share/bulky" \
-      --replace-fail /usr/share/common-licenses "${common-licenses}/share/common-licenses" \
       --replace-fail __DEB_VERSION__  "${finalAttrs.version}"
   '';
 
