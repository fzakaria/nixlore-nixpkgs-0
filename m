From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tiny-wii-backup-manager: disable update check
Date: Wed, 11 Nov 2026 15:18:14 +0000
Message-ID: <586767.patch.aeca277557cd@nixpkgs.nixlore.dev>
In-Reply-To: <586767@nixpkgs.nixlore.dev>
References: <586767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586767/commits/aeca277557cd672092f081b10ce07add732e8b62
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny-wii-backup-manager/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
index c73253dc348c..8f09acb0a328 100644
--- a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
+++ b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
@@ -65,6 +65,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -r package/linux/AppDir/usr/share/icons/hicolor $out/share/icons/
 
     wrapProgram $out/bin/TinyWiiBackupManager \
+      --set-default TWBM_DISABLE_UPDATES 1 \
       --prefix PATH : ${
         lib.makeBinPath [
           xdg-utils
