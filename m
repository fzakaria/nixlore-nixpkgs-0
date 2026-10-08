From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onlyoffice-desktopeditors: fix update script
Date: Thu, 08 Oct 2026 02:30:42 +0000
Message-ID: <571590.patch.624946c60557@nixpkgs.nixlore.dev>
In-Reply-To: <571590@nixpkgs.nixlore.dev>
References: <571590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571590/commits/624946c605579bd6c87147898f8a85fc7811be84
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix | 5 ++++-
 pkgs/by-name/on/onlyoffice-desktopeditors/update.sh   | 2 +-
 2 files changed, 5 insertions(+), 2 deletions(-)
 mode change 100644 => 100755 pkgs/by-name/on/onlyoffice-desktopeditors/update.sh

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 482374cbdd0d..a6ab63978120 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -192,7 +192,10 @@ buildFHSEnv {
         --replace-fail "/usr/bin/onlyoffice-desktopeditors" "$out/bin/onlyoffice-desktopeditors"
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    updateScript = ./update.sh;
+    inherit derivation;
+  };
 
   meta = {
     description = "Office suite that combines text, spreadsheet and presentation editors allowing to create, view and edit local documents";
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/update.sh b/pkgs/by-name/on/onlyoffice-desktopeditors/update.sh
old mode 100644
new mode 100755
index d7b0bc106fa2..362ef184d530
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/update.sh
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/update.sh
@@ -2,4 +2,4 @@
 #!nix-shell -i bash -p curl jq common-updater-scripts
 
 version="$(curl -sL "https://api.github.com/repos/ONLYOFFICE/DesktopEditors/releases?per_page=1" | jq -r ".[0].tag_name" | sed 's/^v//')"
-update-source-version onlyoffice-bin "$version"
+update-source-version onlyoffice-desktopeditors.derivation "$version"
