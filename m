From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tiny-wii-backup-manager: 6.0.8 -> 6.2.0
Date: Wed, 11 Nov 2026 15:18:11 +0000
Message-ID: <586767.patch.b803a71493c2@nixpkgs.nixlore.dev>
In-Reply-To: <586767@nixpkgs.nixlore.dev>
References: <586767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586767/commits/b803a71493c27c79d40310ab015a76ff31dafb6c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mq1/TinyWiiBackupManager/releases/tag/v6.2.0
---
 .../ti/tiny-wii-backup-manager/package.nix        | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
index 46d8cf779313..1816f7b171ae 100644
--- a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
+++ b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   pkg-config,
 
+  aws-lc,
   dbus,
   fontconfig,
   libGL,
@@ -28,21 +29,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tiny-wii-backup-manager";
-  version = "6.0.8";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "mq1";
     repo = "TinyWiiBackupManager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zY/vLzsj256uKMkr+uxXj5SLQPKxfkS3IB0mXePlGiA=";
+    hash = "sha256-df4MYTBiDDaFNfCakJ68Xjjnvbw23zixoSi9ZW5F7Js=";
   };
 
-  cargoHash = "sha256-unv/9LoCpRcfGRq8mo6Y1b5PEf0+5UONi2eked8gfSg=";
-
-  cargoBuildFlags = [
-    "--bin"
-    "twbm-gui"
-  ];
+  cargoHash = "sha256-ljildHQccDyZlbJyrS38FZLY2bgDomkwHHTAJ6JdHQ4=";
 
   nativeBuildInputs = [
     makeWrapper
@@ -50,6 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     dbus
     fontconfig
     libGL
@@ -71,8 +68,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = false;
 
   postInstall = ''
-    mv $out/bin/twbm-gui $out/bin/TinyWiiBackupManager
-
     install -Dm644 package/linux/AppDir/usr/share/applications/it.mq1.TinyWiiBackupManager.desktop \
       $out/share/applications/it.mq1.TinyWiiBackupManager.desktop
     install -Dm644 package/linux/it.mq1.TinyWiiBackupManager.metainfo.xml \
