From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] fribidi: add pango/libass in passthru.tests
Date: Tue, 29 Sep 2026 13:31:09 +0000
Message-ID: <568258.patch.78de0904d9df@nixpkgs.nixlore.dev>
In-Reply-To: <568258@nixpkgs.nixlore.dev>
References: <568258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568258/commits/78de0904d9df40f36d20d302e496385d71220f55
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b39b2d0dab31bd72cb1d851df4c923a181fd6b5)
---
 pkgs/by-name/fr/fribidi/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix
index 5ba9a58fbfb0..6d36dd5cb5f1 100644
--- a/pkgs/by-name/fr/fribidi/package.nix
+++ b/pkgs/by-name/fr/fribidi/package.nix
@@ -9,6 +9,10 @@
   fixDarwinDylibNames,
   python3,
   testers,
+
+  # for passthru.tests
+  pango,
+  libass,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };
+    inherit pango libass;
   };
 
   meta = {
