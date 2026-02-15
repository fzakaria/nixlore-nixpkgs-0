From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.lgpio: use finalAttrs pattern
Date: Sun, 15 Feb 2026 12:37:24 +0000
Message-ID: <490653.patch.368980bbef25@nixpkgs.nixlore.dev>
In-Reply-To: <490653@nixpkgs.nixlore.dev>
References: <490653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490653/commits/368980bbef2531b7a65be5a84b956d83336909dc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only possible since #271387.
---
 pkgs/by-name/lg/lgpio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lg/lgpio/package.nix b/pkgs/by-name/lg/lgpio/package.nix
index c3fb1caf639d..fabb0d2aea7c 100644
--- a/pkgs/by-name/lg/lgpio/package.nix
+++ b/pkgs/by-name/lg/lgpio/package.nix
@@ -20,7 +20,7 @@
 let
   mkDerivation = if pyProject == "" then stdenv.mkDerivation else buildPythonPackage;
 in
-mkDerivation rec {
+mkDerivation (finalAttrs: {
   pname = "lgpio";
   version = "0.2.2";
   format = if pyProject == "" then null else "setuptools";
@@ -28,7 +28,7 @@ mkDerivation rec {
   src = fetchFromGitHub {
     owner = "joan2937";
     repo = "lg";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-92lLV+EMuJj4Ul89KIFHkpPxVMr/VvKGEocYSW2tFiE=";
   };
 
@@ -67,4 +67,4 @@ mkDerivation rec {
     maintainers = with lib.maintainers; [ doronbehar ];
     platforms = lib.platforms.linux;
   };
-}
+})
