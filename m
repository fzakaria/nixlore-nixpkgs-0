From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sneakerweb: add updateScript
Date: Fri, 20 Nov 2026 13:55:31 +0000
Message-ID: <590870.patch.80646befd3d2@nixpkgs.nixlore.dev>
In-Reply-To: <590870@nixpkgs.nixlore.dev>
References: <590870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590870/commits/80646befd3d247b0ce456a185251630fa79338fb
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sneakerweb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sn/sneakerweb/package.nix b/pkgs/by-name/sn/sneakerweb/package.nix
index d5a43d9cf9c8..6aa0e0d45ad1 100644
--- a/pkgs/by-name/sn/sneakerweb/package.nix
+++ b/pkgs/by-name/sn/sneakerweb/package.nix
@@ -4,6 +4,7 @@
   fetchFromCodeberg,
   stdenv,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "A parallel web transported by physical media";
     homepage = "https://sneakerweb.org/";
