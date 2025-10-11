From: "Miguel Villa Floran" <miguel.villafloran@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Implement suggested changes
Date: Sat, 11 Oct 2025 00:24:53 +0000
Message-ID: <450850.patch.feb21f976e82@nixpkgs.nixlore.dev>
In-Reply-To: <450850@nixpkgs.nixlore.dev>
References: <450850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450850/commits/feb21f976e820f3ac61eb4cf65730c0dff683f19
X-GitHub-Login: Kaweees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-plugin-dds/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-plugin-dds/package.nix b/pkgs/by-name/ze/zenoh-plugin-dds/package.nix
index 8421485cbde8..41b098d50c8c 100644
--- a/pkgs/by-name/ze/zenoh-plugin-dds/package.nix
+++ b/pkgs/by-name/ze/zenoh-plugin-dds/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
   cmake,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zenoh-plugin-dds";
   version = "1.4.0"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-plugin-dds";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-vSFgxSSbLEwpwPznvy+m66Z5grgmxZiIom/I4p0xris=";
   };
 
@@ -22,14 +22,15 @@ rustPlatform.buildRustPackage rec {
     rustPlatform.bindgenHook
   ];
 
-  # Some test time out
-  doCheck = false;
+  checkFlags = [
+    "--skip=test_name_that_times_out"
+  ];
 
   meta = {
     description = "Zenoh plugin for DDS";
     longDescription = "A zenoh plug-in that allows to transparently route DDS data. This plugin can be used by DDS applications to leverage zenoh for geographical routing or for better scaling discovery";
     homepage = "https://github.com/eclipse-zenoh/zenoh-plugin-dds";
-    changelog = "https://github.com/eclipse-zenoh/zenoh-plugin-dds/releases/tag/${src.rev}";
+    changelog = "https://github.com/eclipse-zenoh/zenoh-plugin-dds/releases/tag/${finalAttrs.src.rev}";
     license = with lib.licenses; [
       epl20
       asl20
@@ -38,4 +39,4 @@ rustPlatform.buildRustPackage rec {
     platforms = lib.platforms.linux;
     mainProgram = "zenoh-bridge-dds";
   };
-}
+})
