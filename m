From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fire: 1.5.0b-unstable-2025-09-20 -> 1.5.0
Date: Wed, 08 Oct 2025 21:25:38 +0000
Message-ID: <450071.patch.1e7bed452d71@nixpkgs.nixlore.dev>
In-Reply-To: <450071@nixpkgs.nixlore.dev>
References: <450071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450071/commits/1e7bed452d71cd2fcd8e87dd360865fa9e97b667
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fire/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/fire/package.nix b/pkgs/by-name/fi/fire/package.nix
index c5d17a81a6ff..4d250aa84026 100644
--- a/pkgs/by-name/fi/fire/package.nix
+++ b/pkgs/by-name/fi/fire/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   fetchFromGitHub,
   runCommand,
-  unstableGitUpdater,
+  gitUpdater,
   catch2_3,
   cmake,
   fontconfig,
@@ -78,14 +78,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fire";
-  version = "1.5.0b-unstable-2025-09-20";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "jerryuhoo";
     repo = "Fire";
-    rev = "34a424a4fc50984213b6e98e3aaae3dcb8e960c4";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ZTsZ/J5aeyjg4pxhjjIkgoTB5sSg2jpeKAp/uc4V+aQ=";
+    hash = "sha256-i8viPGErCuLSuRWstDtLwQ3XBz9gfiHin7Zvvq8l3kA=";
   };
 
   postPatch =
@@ -162,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf --add-rpath ${lib.makeLibraryPath x11Libs} $out/bin/Fire
   '';
 
-  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
     description = "Multi-band distortion plugin by Wings";
