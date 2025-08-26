From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wio: 0.17.3-unstable-2024-04-30 -> 0.19.0
Date: Tue, 26 Aug 2025 11:31:06 +0000
Message-ID: <437089.patch.e7f04f0fb94b@nixpkgs.nixlore.dev>
In-Reply-To: <437089@nixpkgs.nixlore.dev>
References: <437089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437089/commits/e7f04f0fb94b7fcbecf4dd26c13329eea205a2d8
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wio/package.nix | 12 ++++++------
 pkgs/top-level/all-packages.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wi/wio/package.nix b/pkgs/by-name/wi/wio/package.nix
index ea8ce6fcf379..76df2d97ff99 100644
--- a/pkgs/by-name/wi/wio/package.nix
+++ b/pkgs/by-name/wi/wio/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitLab,
   alacritty,
   cage,
   cairo,
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wio";
-  version = "0.17.3-unstable-2024-04-30";
+  version = "0.19.0";
 
-  src = fetchFromGitHub {
-    owner = "Rubo3";
+  src = fetchFromGitLab {
+    owner = "Rubo";
     repo = "wio";
-    rev = "9d459df379efdcf20ea10906c48c79c506c32066";
-    hash = "sha256-Bn7mCVQPH/kH2WRsGPPGIGgvk0r894zZHCHl6BVmWVg=";
+    rev = finalAttrs.version;
+    hash = "sha256-Ol9/dMYg1L+3jGFMpKsAPUAA7hkxu/v88JrI3v+ozAM=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3072866de458..f528d9ca0c28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4529,7 +4529,7 @@ with pkgs;
   web-eid-app = libsForQt5.callPackage ../tools/security/web-eid-app { };
 
   wio = callPackage ../by-name/wi/wio/package.nix {
-    wlroots = wlroots_0_17;
+    wlroots = wlroots_0_19;
   };
 
   wring = nodePackages.wring;
