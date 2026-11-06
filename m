From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python31Packages.adb-enhanced: fix build
Date: Fri, 06 Nov 2026 20:38:48 +0000
Message-ID: <584147.patch.aa11d9705e4c@nixpkgs.nixlore.dev>
In-Reply-To: <584147@nixpkgs.nixlore.dev>
References: <584147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584147/commits/aa11d9705e4ce13aefe877fef2177fc9993cd101
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/adb-enhanced/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/python-modules/adb-enhanced/default.nix b/pkgs/development/python-modules/adb-enhanced/default.nix
index 6aa4cdd3969f..7cfd38c44421 100644
--- a/pkgs/development/python-modules/adb-enhanced/default.nix
+++ b/pkgs/development/python-modules/adb-enhanced/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   docopt,
   fetchFromGitHub,
-  fetchpatch,
   setuptools,
   jdk11,
   psutil,
@@ -20,13 +19,6 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     hash = "sha256-RKMF2Cn3wd5p3SdC22BO5AeINaq8u3+1t+3QkXYjbpE=";
   };
-  patches = [
-    # psutil==7.2.1 -> psutil==7.2.2
-    (fetchpatch {
-      url = "https://github.com/ashishb/adb-enhanced/pull/337.patch";
-      hash = "sha256-BRpdgLS6CNkmyj+OwnIaqfkmz1jzZg/qtoiN32jUIog=";
-    })
-  ];
 
   build-system = [ setuptools ];
 
