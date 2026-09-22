From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amnezia-vpn: 5.0.1.5 -> 5.0.3.0
Date: Tue, 22 Sep 2026 19:43:51 +0000
Message-ID: <565987.patch.f9cb3540a88b@nixpkgs.nixlore.dev>
In-Reply-To: <565987@nixpkgs.nixlore.dev>
References: <565987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565987/commits/f9cb3540a88bcd2a92220e0ab49f3b5d74a9dbcc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use new cmake option to disable update checks.
---
 pkgs/by-name/am/amnezia-vpn/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
index e67578db1b82..73de41bbe6eb 100644
--- a/pkgs/by-name/am/amnezia-vpn/package.nix
+++ b/pkgs/by-name/am/amnezia-vpn/package.nix
@@ -84,7 +84,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "amnezia-vpn";
-  version = "5.0.1.5";
+  version = "5.0.3.0";
 
   __structuredAttrs = true;
 
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "amnezia-vpn";
     repo = "amnezia-client";
     tag = finalAttrs.version;
-    hash = "sha256-pSuKAv/Vy4k9kCotIzN1g5NbnyUG/6hDeuQQcGOt5Ow=";
+    hash = "sha256-ryKvEy4Oj6PP0WTs+XWqHSVInrVhP0tZcQqgs7gHOls=";
     fetchSubmodules = true;
     # Preserve VCS metadata needed by the build before .git is removed.
     postCheckout = ''
@@ -204,6 +204,8 @@ stdenv.mkDerivation (finalAttrs: {
     export PREM_V1_ENDPOINT="${prem-v1-endpoint}"
   '';
 
+  cmakeFlags = [ "-DCLIENT_ENABLE_APP_UPDATES=0" ];
+
   installPhase = ''
     runHook preInstall
 
