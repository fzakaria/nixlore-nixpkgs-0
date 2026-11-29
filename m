From: "Markus J. Ankenbrand" <markus.ankenbrand@uni-wuerzburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcmtk: 3.7.0 -> 3.7.1
Date: Sun, 29 Nov 2026 18:04:59 +0000
Message-ID: <595156.patch.ee1ec556c4c5@nixpkgs.nixlore.dev>
In-Reply-To: <595156@nixpkgs.nixlore.dev>
References: <595156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595156/commits/ee1ec556c4c5f10a3ed301b9c3463717991969a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #591287

(cherry picked from commit 2b7c86593e80bd3ed32076c081930c523a878bb6)
---
 pkgs/by-name/dc/dcmtk/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dc/dcmtk/package.nix b/pkgs/by-name/dc/dcmtk/package.nix
index 8863f2253183..6df2428ce42b 100644
--- a/pkgs/by-name/dc/dcmtk/package.nix
+++ b/pkgs/by-name/dc/dcmtk/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dcmtk";
-  version = "3.7.0";
+  version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "DCMTK";
     repo = "dcmtk";
     tag = "DCMTK-${finalAttrs.version}";
-    hash = "sha256-JUF3IX0LOtpeAJPuTbAJo79sCuPuhh7KNIuQJfcFN/A=";
+    hash = "sha256-FBsaD4tjJ2p8LTlvlc522Nsmb4eFJugLiCuHv+UpgwY=";
   };
 
   patches = [
@@ -31,11 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/DCMTK/dcmtk/commit/f9fbc4f3687a43e8342d85ef5584edf6f15f9fc9.patch";
       hash = "sha256-8ZbcmUYjzbnFxlzKhhE11LeUmr46Mr/gkZdD9V4ocKg=";
     })
-    # Remove when updating past 3.7.0.
+    # Remove when updating past 3.7.1.
     (fetchpatch {
-      name = "CVE-2026-5663.patch";
-      url = "https://github.com/DCMTK/dcmtk/commit/edbb085e45788dccaf0e64d71534cfca925784b8.patch";
-      hash = "sha256-aSK/G5zI1Zyz0aonxnbWP/W5Ra6xCBYGxgPhM+05LXs=";
+      name = "CVE-2026-133168.patch";
+      url = "https://github.com/DCMTK/dcmtk/commit/c22836c449bb81834fee5d883e9ebd9d7dab90b9.patch";
+      hash = "sha256-PZ7ZmZql1svCY9yyrapLkHPN1hHW9oMymatxt4Y0m6M=";
     })
     # The following patches are taken from the Debian package
     # See https://salsa.debian.org/med-team/dcmtk
