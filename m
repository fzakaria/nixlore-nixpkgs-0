From: "zzbaron" <zzbarona@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptomator: fix GTK file chooser drawing failure due to freetype conflict
Date: Thu, 02 Apr 2026 07:17:24 +0000
Message-ID: <505932.patch.ffab35a8e82c@nixpkgs.nixlore.dev>
In-Reply-To: <505932@nixpkgs.nixlore.dev>
References: <505932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505932/commits/ffab35a8e82cd790c7fb8fd8adca531043693d6c
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptomator/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index 223b1e83adb1..feefd0c4e951 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -10,6 +10,7 @@
   maven,
   wrapGAppsHook3,
   nix-update-script,
+  freetype,
 }:
 
 let
@@ -86,6 +87,7 @@ maven.buildMavenPackage rec {
         lib.makeLibraryPath [
           fuse3
           libayatana-appindicator
+          freetype
         ]
       }" \
       --set JAVA_HOME "${jdk.home}"
@@ -119,6 +121,7 @@ maven.buildMavenPackage rec {
     glib
     jdk
     libayatana-appindicator
+    freetype
   ];
 
   passthru.updateScript = nix-update-script { };
