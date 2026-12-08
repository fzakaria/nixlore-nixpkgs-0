From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpclient: 3.2.0 -> 3.7.1
Date: Tue, 08 Dec 2026 00:02:06 +0000
Message-ID: <599018.patch.78cfb0d9c735@nixpkgs.nixlore.dev>
In-Reply-To: <599018@nixpkgs.nixlore.dev>
References: <599018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599018/commits/78cfb0d9c735718aed988b75074482f5db81de6f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gpauth now also requires gnutls to build.

(cherry picked from commit d10c28485ba275150a5e39f0a4948d94541a658c)
---
 pkgs/by-name/gp/gpauth/package.nix   | 2 ++
 pkgs/by-name/gp/gpclient/package.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index b990f4b47de1..0921dd6f0c5b 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -3,6 +3,7 @@
   lib,
   gpclient,
   glib-networking,
+  gnutls,
   makeBinaryWrapper,
   openssl,
   pkg-config,
@@ -35,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapGAppsHook3
   ];
   buildInputs = [
+    gnutls
     openssl
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/gp/gpclient/package.nix b/pkgs/by-name/gp/gpclient/package.nix
index 3fce0b521533..f4792effbeba 100644
--- a/pkgs/by-name/gp/gpclient/package.nix
+++ b/pkgs/by-name/gp/gpclient/package.nix
@@ -63,17 +63,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gpclient";
-  version = "3.2.0";
+  version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "yuezk";
     repo = "GlobalProtect-openconnect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nQl+zXsO+8hxZ+RLPA+hxEX7FhM2GN22Qb1sTFxvPKk=";
+    hash = "sha256-iqKaXx7INfhlOEz5Boh45CJTsB5fxHkDR7rmpP8FOoI=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-CqcGbfsIMSnCYUwvgC+jXDINJr9zaLHgc8VsOmHT1go=";
+  cargoHash = "sha256-y+3+O0kW+s9NQmUpIpIIzFXbJ3n6yCUicGwyOVd6Iok=";
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--use-github-releases" ];
