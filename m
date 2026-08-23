From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gsmlib: fix version, license; modernize
Date: Sun, 23 Aug 2026 01:59:18 +0000
Message-ID: <555582.patch.873957f0d426@nixpkgs.nixlore.dev>
In-Reply-To: <555582@nixpkgs.nixlore.dev>
References: <555582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555582/commits/873957f0d4260c1ab81d1a3f2774e28926ce56c7
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gsmlib/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gs/gsmlib/package.nix b/pkgs/by-name/gs/gsmlib/package.nix
index 764325b96e99..6580fffaa930 100644
--- a/pkgs/by-name/gs/gsmlib/package.nix
+++ b/pkgs/by-name/gs/gsmlib/package.nix
@@ -6,13 +6,16 @@
 }:
 stdenv.mkDerivation {
   pname = "gsmlib";
-  version = "unstable-2017-10-06";
+  version = "0-unstable-2017-10-06";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "x-logLT";
     repo = "gsmlib";
     rev = "4f794b14450132f81673f7d3570c5a859aecf7ae";
-    sha256 = "16v8aj914ac1ipf14a867ljib3gy7fhzd9ypxnsg9l0zi8mm3ml5";
+    hash = "sha256-hdZRK4of0PS07den9qE7/o0VJT0GKRLcjYEpEpJUaJs=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -25,7 +28,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Library to access GSM mobile phones through GSM modems";
     homepage = "https://github.com/x-logLT/gsmlib";
-    license = lib.licenses.lgpl2;
+    license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.misuzu ];
   };
