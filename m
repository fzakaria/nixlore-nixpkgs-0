From: =?utf-8?q?Andr=C3=A9_Kugland?= <kugland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] puredata: 0.55-2 -> 0.56-5
Date: Sun, 27 Sep 2026 15:38:40 +0000
Message-ID: <567538.patch.039ba11bdbf5@nixpkgs.nixlore.dev>
In-Reply-To: <567538@nixpkgs.nixlore.dev>
References: <567538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567538/commits/039ba11bdbf5e3157832201f4f2a9d87f7e8100d
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the GCC 15 build fix patch, which is included upstream as of
this release.

Also fix meta.changelog: the old msp.puredata.info URL now redirects
to a dead path on msp.ucsd.edu. Point it at msp.ucsd.edu's own mirror
of the manual instead, which renders properly and is kept in sync
with releases, templated on the version so it keeps working across
future bumps.

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/pu/puredata/expose-error.patch |  5 ++---
 pkgs/by-name/pu/puredata/package.nix        | 13 +++----------
 2 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pu/puredata/expose-error.patch b/pkgs/by-name/pu/puredata/expose-error.patch
index 3d7d4103d40b..f2384d8e6927 100644
--- a/pkgs/by-name/pu/puredata/expose-error.patch
+++ b/pkgs/by-name/pu/puredata/expose-error.patch
@@ -1,5 +1,4 @@
 diff --git a/src/m_pd.h b/src/m_pd.h
-index c658fa5..a3a506c 100644
 --- a/src/m_pd.h
 +++ b/src/m_pd.h
 @@ -8,6 +8,8 @@
@@ -9,5 +8,5 @@ index c658fa5..a3a506c 100644
 +extern void error(const char* fmt, ...);
 +
  #define PD_MAJOR_VERSION 0
- #define PD_MINOR_VERSION 54
- #define PD_BUGFIX_VERSION 1
+ #define PD_MINOR_VERSION 56
+ #define PD_BUGFIX_VERSION 5
diff --git a/pkgs/by-name/pu/puredata/package.nix b/pkgs/by-name/pu/puredata/package.nix
index 28f4cdddb257..5e33fa61591f 100644
--- a/pkgs/by-name/pu/puredata/package.nix
+++ b/pkgs/by-name/pu/puredata/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   autoreconfHook,
   gettext,
   makeWrapper,
@@ -16,22 +15,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "puredata";
-  version = "0.55-2";
+  version = "0.56-5";
 
   src = fetchurl {
     url = "http://msp.ucsd.edu/Software/pd-${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-EIKX+NHdGQ346LtKSsNIeSrM9wT5ogUtk8uoybi7Wls=";
+    hash = "sha256-GOynTqtEnb2ND8kY8frVeMhjKscwYJ1/I9RLsmEpH0E=";
   };
 
   patches = [
     # expose error function used by dependents
     ./expose-error.patch
-
-    # Fix build with GCC 15
-    (fetchpatch {
-      url = "https://github.com/pure-data/pure-data/commit/95e4105bc1044cbbcbbbcc369480a77c298d7475.patch";
-      hash = "sha256-zFB9m8Nw80X9+a64Uft4tNRA4BHsVr8zxLqAof0jJEI=";
-    })
   ];
 
   nativeBuildInputs = [
@@ -80,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ carlthome ];
     mainProgram = "pd";
-    changelog = "https://msp.puredata.info/Pd_documentation/x5.htm#s1";
+    changelog = "https://msp.ucsd.edu/Pd_documentation/5.current.status.htm#${finalAttrs.version}";
     # last successful hydra build on darwin was in 2025
     broken = stdenv.hostPlatform.isDarwin;
   };
