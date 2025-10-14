From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] gamescope: replace v4l-utils with libv4l
Date: Tue, 14 Oct 2025 17:56:39 +0000
Message-ID: <452012.patch.19b780f3085b@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012/commits/19b780f3085bea9f3fc996eb1ba588aad6aa49ba
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is here for the libdisplay-info subproject
which doesn't require any utils from v4l-utils,
only the library itself
---
 pkgs/by-name/ga/gamescope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 6ef5a971fb23..d559fa4173b5 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   buildPackages,
-  v4l-utils,
+  libv4l,
   fetchFromGitHub,
   fetchpatch,
   meson,
@@ -143,7 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
     # For `libdisplay-info`
     python3
     hwdata
-    v4l-utils
+    libv4l
   ];
 
   buildInputs = [
