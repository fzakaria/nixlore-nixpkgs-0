From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] immich: enable __structuredAttrs and strictDeps
Date: Fri, 25 Sep 2026 12:23:25 +0000
Message-ID: <566831.patch.8a57f7e3e988@nixpkgs.nixlore.dev>
In-Reply-To: <566831@nixpkgs.nixlore.dev>
References: <566831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566831/commits/8a57f7e3e9884944689aa03d2ce05bf850134cb1
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 885c7ab6581f0c3f31c7d8d42f901acf3c70ae20)
---
 pkgs/by-name/im/immich/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index a00894cd16af..85774449d8e4 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -33,6 +33,7 @@
   pango,
   perl,
   pixman,
+  runtimeShellPackage,
   vips_8_17, # thumbnail generation fails with vips 8.18
   buildPackages,
 }:
@@ -117,6 +118,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
   version = "2.7.5";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "immich-app";
     repo = "immich";
@@ -161,6 +165,8 @@ stdenv.mkDerivation (finalAttrs: {
     pixman
     # Required for sharp
     vips'
+    # Required for some packages in node_modules
+    runtimeShellPackage
   ];
 
   env.SHARP_FORCE_GLOBAL_LIBVIPS = 1;
