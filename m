From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nickel.tests.build.nickelWithNix: init
Date: Wed, 14 Oct 2026 13:19:23 +0000
Message-ID: <574009.patch.e1df31dd9b59@nixpkgs.nixlore.dev>
In-Reply-To: <574009@nixpkgs.nixlore.dev>
References: <574009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574009/commits/e1df31dd9b597630d929470569da8df5139d6ce8
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nickel/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index 55da0657f76d..f868367f835d 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -10,6 +10,7 @@
   nixVersions,
   nix-update-script,
   enableNixImport ? false,
+  nickel,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -87,6 +88,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
+  passthru.tests = {
+    build = lib.recurseIntoAttrs {
+      nickelWithNix = nickel.override {
+        enableNixImport = true;
+      };
+    };
+  };
 
   meta = {
     homepage = "https://nickel-lang.org/";
