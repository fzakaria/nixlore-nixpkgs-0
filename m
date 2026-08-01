From: "Neubulae" <neubulaeko@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update regreet package version to 0.5.0
Date: Sat, 01 Aug 2026 09:18:53 +0000
Message-ID: <548018.patch.db30b65fca16@nixpkgs.nixlore.dev>
In-Reply-To: <548018@nixpkgs.nixlore.dev>
References: <548018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548018/commits/db30b65fca16b31e5399265c4b2acbcd94d9aacd
X-GitHub-Login: Neubulae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and fix cargoHash as it's updated with new deps.
---
 pkgs/by-name/re/regreet/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/regreet/package.nix b/pkgs/by-name/re/regreet/package.nix
index 81aad79e092d..15ece70589e0 100644
--- a/pkgs/by-name/re/regreet/package.nix
+++ b/pkgs/by-name/re/regreet/package.nix
@@ -11,23 +11,22 @@
   gtk4,
   pango,
   librsvg,
+  libseccomp,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "regreet";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "rharish101";
     repo = "ReGreet";
     rev = finalAttrs.version;
-    hash = "sha256-WLngdmv5qrHaJ5P2mN/KO3YijwWOs1wKSliaAf3okvs=";
+    hash = "sha256-fJZqEcsqorTJA5qFhJ8wcNZKAC3q/KKFFIEZlrnkGHQ=";
   };
 
-  cargoHash = "sha256-Jt8vGJzCYtpIPWxHHIc4x8zwjTF9tiM4YbBy9o9pxX4=";
-
-  buildFeatures = [ "gtk4_8" ];
+  cargoHash = "sha256-vWZ5lF5VKAPJTamvU/EavMHZsp4Gu2JvH4kbAvOqWTY=";
 
   nativeBuildInputs = [
     pkg-config
@@ -43,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     gst_all_1.gst-plugins-base
     pango
     librsvg
+    libseccomp
   ];
 
   passthru.updateScript = nix-update-script { };
