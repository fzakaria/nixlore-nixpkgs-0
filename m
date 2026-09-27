From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] med: 3.10.1 -> 4.0.1
Date: Sun, 27 Sep 2026 14:02:54 +0000
Message-ID: <567508.patch.3948a846333b@nixpkgs.nixlore.dev>
In-Reply-To: <567508@nixpkgs.nixlore.dev>
References: <567508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567508/commits/3948a846333bb8e85b7bf1608aaf5a2d31cac5ef
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-code with claude opus 5.5
---
 pkgs/by-name/me/med/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/me/med/package.nix b/pkgs/by-name/me/med/package.nix
index 59a323ba595d..bc88a5eb8404 100644
--- a/pkgs/by-name/me/med/package.nix
+++ b/pkgs/by-name/me/med/package.nix
@@ -6,18 +6,18 @@
   cmake,
   pkg-config,
   jsoncpp,
-  readline,
+  icu,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "med";
-  version = "3.10.1";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "allencch";
     repo = "med";
     rev = finalAttrs.version;
-    hash = "sha256-m2lVRSNaklB0Xfqgtyc0lNWXfTD8wTWsE06eGv4FOBE=";
+    hash = "sha256-4NWpP/J35bomvQ7qDw1pGMMCQC7dU5TnAB+32BtnB7E=";
   };
 
   nativeBuildInputs = [
@@ -30,13 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qttools
     qt6.qtwayland
     jsoncpp
-    readline
+    icu
   ];
 
-  postPatch = ''
-    find . -type f -exec sed -i "s|/opt/med|$out/share/med|g" {} +
-  '';
-
   meta = {
     description = "GUI game memory scanner and editor";
     homepage = "https://github.com/allencch/med";
@@ -44,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ zebreus ];
     platforms = lib.platforms.linux;
     license = lib.licenses.bsd3;
-    mainProgram = "med";
+    mainProgram = "med-ui";
   };
 })
