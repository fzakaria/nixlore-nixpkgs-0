From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debian-devscripts: 2.26.8 -> 2.26.16
Date: Mon, 25 May 2026 03:49:36 +0000
Message-ID: <523869.patch.b5abae0a0b78@nixpkgs.nixlore.dev>
In-Reply-To: <523869@nixpkgs.nixlore.dev>
References: <523869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523869/commits/b5abae0a0b781ad0ba9ba0f361287926ce32a127
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debian-devscripts/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/debian-devscripts/package.nix b/pkgs/by-name/de/debian-devscripts/package.nix
index 62971a600963..bc10defdc3a9 100644
--- a/pkgs/by-name/de/debian-devscripts/package.nix
+++ b/pkgs/by-name/de/debian-devscripts/package.nix
@@ -32,14 +32,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "debian-devscripts";
-  version = "2.26.8";
+  version = "2.26.16";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "devscripts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MlBofpMoNQffZXUQnaqv0blRwHOIhmVuHWYsttoPP5M=";
+    hash = "sha256-XqcoFWJ57JMthvYvnlgrulHb/HRdda7H0N1V/qKi2t0=";
   };
 
   patches = [
@@ -47,9 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/Debian/devscripts/pull/2
     ./hardening-check-obey-binutils-env-vars.patch
 
-    # Write to stdout and exit 0 for --help, --version
-    # https://salsa.debian.org/debian/devscripts/-/merge_requests/637
-    ./write-to-stdout-and-exit-0.patch
   ];
 
   postPatch = ''
