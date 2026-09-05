From: "Oliver Hagenauer" <oliverhagenauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notion-electron: 2.2.3 -> 2.4.0
Date: Sat, 05 Sep 2026 15:18:23 +0000
Message-ID: <560232.patch.522f3a06ac29@nixpkgs.nixlore.dev>
In-Reply-To: <560232@nixpkgs.nixlore.dev>
References: <560232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560232/commits/522f3a06ac292e9dbe563a4ab4f4ce2737a4913d
X-GitHub-Login: Mowerick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notion-electron/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/no/notion-electron/package.nix b/pkgs/by-name/no/notion-electron/package.nix
index 956b92b06f8f..b7a0f55b50c2 100644
--- a/pkgs/by-name/no/notion-electron/package.nix
+++ b/pkgs/by-name/no/notion-electron/package.nix
@@ -4,21 +4,22 @@
   buildNpmPackage,
   makeWrapper,
   desktop-file-utils,
-  electron,
+  electron_42,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "notion-electron";
-  version = "2.2.3";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "anechunaev";
     repo = "notion-electron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Or0Dd9ZfKfyi6DbDHOgCK1zz+PUHeONCfb53C1dIqS8=";
+    hash = "sha256-9p5GjTxXKkmUbE7uGeM/LUiZNygoZDlAWV4xpY8BPlg=";
   };
 
-  npmDepsHash = "sha256-39zUDddZVK5XwKJeBfmVDNHPkcLJgRcXJX9c3RYftlA";
+  npmDepsHash = "sha256-cCS2DTt3H3+eLd+cv7AeaVEryXmaF74VFqsf2px0exs=";
 
   __structuredAttrs = true;
 
@@ -40,16 +41,20 @@ buildNpmPackage (finalAttrs: {
 
     cp assets/icons/desktop.png $out/share/icons/hicolor/256x256/apps/notion-electron.png
 
+    cp -r assets $out/lib/node_modules/notion-electron/
+
     desktop-file-edit \
       --set-key="Exec" --set-value="notion-electron %U" \
       $out/share/applications/notion-electron.desktop
 
     # Disable update functionality as it will be handled via nixpkgs
-    makeWrapper ${electron}/bin/electron $out/bin/notion-electron \
+    makeWrapper ${electron_42}/bin/electron $out/bin/notion-electron \
               --add-flags '--disable-update-functionality' \
               --add-flags $out/lib/node_modules/notion-electron
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Enhanced Notion Desktop client for Linux";
     homepage = "https://github.com/anechunaev/notion-electron";
