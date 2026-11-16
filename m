From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trippy: enable structuredAttrs
Date: Mon, 16 Nov 2026 00:50:27 +0000
Message-ID: <588828.patch.cf47b98bf361@nixpkgs.nixlore.dev>
In-Reply-To: <588828@nixpkgs.nixlore.dev>
References: <588828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588828/commits/cf47b98bf361f347150ce55bea9171f740373d97
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trippy/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trippy/package.nix b/pkgs/by-name/tr/trippy/package.nix
index f3603c87b373..4a242b5d65c6 100644
--- a/pkgs/by-name/tr/trippy/package.nix
+++ b/pkgs/by-name/tr/trippy/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "trippy";
   version = "0.13.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "fujiapple852";
     repo = "trippy";
@@ -21,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-kVqj+rYPxfv/9h+HDdSL5jU6DoU5KoJVVQot4O4WVNc=";
 
-  cargoBuildFlags = [ "--package trippy" ];
+  cargoBuildFlags = [ "--package=trippy" ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     local INSTALL="$out/bin/trip"
