From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] peaclock: modernize derivation, move variable out of top-level
Date: Mon, 01 Jun 2026 15:16:31 +0000
Message-ID: <526744.patch.5064aab579a2@nixpkgs.nixlore.dev>
In-Reply-To: <526744@nixpkgs.nixlore.dev>
References: <526744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526744/commits/5064aab579a248bb9b64298f3a76ebf3ddbcc1e0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/peaclock/default.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix             |  4 +---
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/peaclock/default.nix b/pkgs/applications/misc/peaclock/default.nix
index daf65937b5b4..ea2594deb2d3 100644
--- a/pkgs/applications/misc/peaclock/default.nix
+++ b/pkgs/applications/misc/peaclock/default.nix
@@ -1,21 +1,21 @@
 {
   lib,
-  stdenv,
+  gccStdenv,
   fetchFromGitHub,
   cmake,
   libpthread-stubs,
   icu,
 }:
 
-stdenv.mkDerivation rec {
+gccStdenv.mkDerivation (finalAttrs: {
   pname = "peaclock";
   version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "octobanana";
     repo = "peaclock";
-    rev = version;
-    sha256 = "1582vgslhpgbvcd7ipgf1d1razrvgpq1f93q069yr2bbk6xn8i16";
+    tag = finalAttrs.version;
+    hash = "sha256-JkRku5lrieyTAXgkF/B9O3+VQwvu3Xga2+tdSPXbApU=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -32,4 +32,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ djanatyn ];
     mainProgram = "peaclock";
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1bfd37c297af..a081a95e7e4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9639,9 +9639,7 @@ with pkgs;
       ;
   };
 
-  peaclock = callPackage ../applications/misc/peaclock {
-    stdenv = gccStdenv;
-  };
+  peaclock = callPackage ../applications/misc/peaclock { };
 
   pianoteq = callPackage ../applications/audio/pianoteq { };
 
