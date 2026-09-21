From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aurral: add nixos test as passthru.tests
Date: Mon, 21 Sep 2026 12:58:12 +0000
Message-ID: <565541.patch.a656b8566258@nixpkgs.nixlore.dev>
In-Reply-To: <565541@nixpkgs.nixlore.dev>
References: <565541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565541/commits/a656b85662584c186a22e35c27cf5d55a3867247
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bdc51c9699b265f88adf3fc88e5dde7f4557860)
---
 pkgs/by-name/au/aurral/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index d471f124b484..b2780300bcf2 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -13,6 +13,7 @@
   makeFontsConf,
   noto-fonts-color-emoji,
   dejavu_fonts,
+  nixosTests,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -122,7 +123,10 @@ buildNpmPackage (finalAttrs: {
     chmod +x $out/bin/aurral
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = nixosTests.aurral;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Aurral is the Lidarr companion for self-hosted music discovery";
