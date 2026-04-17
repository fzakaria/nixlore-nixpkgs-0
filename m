From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osrm-backend: 6.0.0 -> 26.4.0
Date: Fri, 17 Apr 2026 13:46:36 +0000
Message-ID: <510910.patch.b894a6412bb7@nixpkgs.nixlore.dev>
In-Reply-To: <510910@nixpkgs.nixlore.dev>
References: <510910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510910/commits/b894a6412bb72e2ac00b6c61ebb8e7b2eacb71ab
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Project-OSRM/osrm-backend/releases/tag/v26.4.0
---
 pkgs/by-name/os/osrm-backend/package.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/os/osrm-backend/package.nix b/pkgs/by-name/os/osrm-backend/package.nix
index c165663b89a3..9e7282fe669c 100644
--- a/pkgs/by-name/os/osrm-backend/package.nix
+++ b/pkgs/by-name/os/osrm-backend/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   pkg-config,
   bzip2,
@@ -18,23 +17,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osrm-backend";
-  version = "6.0.0";
+  version = "26.4.0";
 
   src = fetchFromGitHub {
     owner = "Project-OSRM";
     repo = "osrm-backend";
-    tag = "V${finalAttrs.version}";
-    hash = "sha256-R2Sx+DbT6gROI8X1fkxqOGbMqgmsnNiw2rUX6gSZuTs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DV0oy++PrOwbybFEFRWnNxGfYshgsqDaHrHuVoTlIXE=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "Fix-build-with-Boost-1.89.0.patch";
-      url = "https://github.com/Project-OSRM/osrm-backend/commit/a2e159d0d4f6b3922ee0cb058a800230cf90642e.patch?full_index=1";
-      hash = "sha256-c+4Ll660jHLnFolehCpZQLca4pmyVsBfjwSY1BHBh40=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -70,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://project-osrm.org/";
     description = "Open Source Routing Machine computes shortest paths in a graph. It was designed to run well with map data from the Openstreetmap Project";
-    changelog = "https://github.com/Project-OSRM/osrm-backend/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/Project-OSRM/osrm-backend/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ erictapen ];
     platforms = lib.platforms.unix;
