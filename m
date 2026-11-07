From: "Geoffry Song" <goffrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] oo7: 0.6.0 -> 0.7.1
Date: Sat, 07 Nov 2026 01:11:55 +0000
Message-ID: <584231.patch.3ff719758b59@nixpkgs.nixlore.dev>
In-Reply-To: <584231@nixpkgs.nixlore.dev>
References: <584231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584231/commits/3ff719758b599df17e5f3eacb84d18b968733164
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`oo7-pam` gained a libpam dependency, so add `pam` to buildInputs.
---
 pkgs/by-name/oo/oo7-pam/package.nix | 2 ++
 pkgs/by-name/oo/oo7/package.nix     | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oo/oo7-pam/package.nix b/pkgs/by-name/oo/oo7-pam/package.nix
index f0598168a81d..d6479b8dd309 100644
--- a/pkgs/by-name/oo/oo7-pam/package.nix
+++ b/pkgs/by-name/oo/oo7-pam/package.nix
@@ -3,6 +3,7 @@
   meson,
   ninja,
   oo7,
+  pam,
   pkg-config,
   rustPlatform,
   rustc,
@@ -30,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    pam
     systemdLibs
   ];
 
diff --git a/pkgs/by-name/oo/oo7/package.nix b/pkgs/by-name/oo/oo7/package.nix
index fe4f60248c95..620e7f554d9a 100644
--- a/pkgs/by-name/oo/oo7/package.nix
+++ b/pkgs/by-name/oo/oo7/package.nix
@@ -10,20 +10,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oo7";
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "linux-credentials";
     repo = "oo7";
     tag = finalAttrs.version;
-    hash = "sha256-FPt37KEap7z1ant+6VHqqFBRwwE4YV3yQrc0V/kd+Mo=";
+    hash = "sha256-mwmMCr3qmkMnm0L0W5XDJawM2GtM4SIXqtJSfaW/pgY=";
   };
 
   # TODO: this won't cover tests from the client crate
   # Additionally cargo-credential will also not be built here
   buildAndTestSubdir = "cli";
 
-  cargoHash = "sha256-79bSlSbDaOtAXsJe1suMhvhsC/LoSDMZ+G/dhTTQ4EA=";
+  cargoHash = "sha256-K0S3J6i3tf/yeu8dkrIvoKlImyFq+JipDrLz5bFy8q4=";
 
   nativeBuildInputs = [ pkg-config ];
 
