From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] florist: unpin gnat13
Date: Wed, 12 Aug 2026 16:35:16 +0000
Message-ID: <551934.patch.75420b8d77fa@nixpkgs.nixlore.dev>
In-Reply-To: <551934@nixpkgs.nixlore.dev>
References: <551934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551934/commits/75420b8d77fa71df05e19138326132d92943caf5
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

florist has been pinned to gnat 13 since its init in november 2024, but
it builds fine with modern gnat and nothing seems to indicate that this
pin is necessary, so we remove it.
---
 pkgs/by-name/fl/florist/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/florist/package.nix b/pkgs/by-name/fl/florist/package.nix
index 1408ba11e52e..712bdd17f597 100644
--- a/pkgs/by-name/fl/florist/package.nix
+++ b/pkgs/by-name/fl/florist/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
-  gnat13,
-  gnat13Packages,
+  gnat,
+  gnatPackages,
   fetchFromGitHub,
   lib,
 }:
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [ "--enable-shared" ];
 
   nativeBuildInputs = [
-    gnat13
-    gnat13Packages.gprbuild
+    gnat
+    gnatPackages.gprbuild
   ];
 
   meta = {
