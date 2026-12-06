From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-notify_push: 1.4.1 -> 1.4.2
Date: Sun, 06 Dec 2026 07:41:55 +0000
Message-ID: <598236.patch.adce00b7ad12@nixpkgs.nixlore.dev>
In-Reply-To: <598236@nixpkgs.nixlore.dev>
References: <598236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598236/commits/adce00b7ad1262eee7ad8704e668233252d44a0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-notify_push/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-notify_push/package.nix b/pkgs/by-name/ne/nextcloud-notify_push/package.nix
index 18ae85789e93..70c0484c0030 100644
--- a/pkgs/by-name/ne/nextcloud-notify_push/package.nix
+++ b/pkgs/by-name/ne/nextcloud-notify_push/package.nix
@@ -16,16 +16,16 @@ rustPlatform.buildRustPackage rec {
   # in nixpkgs!
   # For that, check the `<dependencies>` section of `appinfo/info.xml`
   # in the app (https://github.com/nextcloud/notify_push/blob/main/appinfo/info.xml)
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "nextcloud";
     repo = "notify_push";
     tag = "v${version}";
-    hash = "sha256-lg/gffgfUJHLCL1TOPdYAw7DtRZeGDH+jO9deQSUbEY=";
+    hash = "sha256-xkPcE01gtzbE95XimBWjvV500+rnAeb5we+iRce00o8=";
   };
 
-  cargoHash = "sha256-skKOCJBtpvtdc594eOxbvSIl+SucaH0jl1gFv9kfvNA=";
+  cargoHash = "sha256-2tJ1rIw+NoVo9sh8qOtPszD55Gg8vjuX0jI2z9bunxo=";
 
   nativeBuildInputs = [
     pkg-config
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
     app = fetchNextcloudApp {
       appName = "notify_push";
       appVersion = version;
-      hash = "sha256-C/2jXLpuIbxjWO3kMb3nkLA5762uVLuzk1YPz/YSfjY=";
+      hash = "sha256-S9LWLeLeOBTjmSl7wkQ+0SejynMOVAl2qVnAtaicw4A=";
       license = "agpl3Plus";
       homepage = "https://github.com/nextcloud/notify_push";
       url = "https://github.com/nextcloud-releases/notify_push/releases/download/v${version}/notify_push-v${version}.tar.gz";
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage rec {
 
       buildAndTestSubdir = "test_client";
 
-      cargoHash = "sha256-skKOCJBtpvtdc594eOxbvSIl+SucaH0jl1gFv9kfvNA=";
+      cargoHash = "sha256-2tJ1rIw+NoVo9sh8qOtPszD55Gg8vjuX0jI2z9bunxo=";
 
       meta = meta // {
         mainProgram = "test_client";
@@ -62,7 +62,7 @@ rustPlatform.buildRustPackage rec {
     tests =
       lib.mapAttrs' (
         k: { with-postgresql-and-redis, ... }: lib.nameValuePair k with-postgresql-and-redis
-      ) nixosTests.nextcloud
+      ) (lib.filterAttrs (n: v: !lib.isBool v) nixosTests.nextcloud)
       // {
         inherit test_client;
       };
