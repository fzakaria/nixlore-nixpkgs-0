From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zuo: 1.9 -> 1.12
Date: Sun, 21 Sep 2025 04:14:17 +0000
Message-ID: <444854.patch.8529bb5b1601@nixpkgs.nixlore.dev>
In-Reply-To: <444854@nixpkgs.nixlore.dev>
References: <444854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444854/commits/8529bb5b1601d3ce08783fbfa880702bca88bc96
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zu/zuo/package.nix | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/zu/zuo/package.nix b/pkgs/by-name/zu/zuo/package.nix
index 00b4ece29cd2..e8feefb28059 100644
--- a/pkgs/by-name/zu/zuo/package.nix
+++ b/pkgs/by-name/zu/zuo/package.nix
@@ -2,27 +2,39 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  autoreconfHook,
+  buildPackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zuo";
-  version = "1.9";
+  version = "1.12";
 
   src = fetchFromGitHub {
     owner = "racket";
     repo = "zuo";
-    rev = "v${version}";
-    hash = "sha256-F7ba/4VVVhNDK/wqk+kgJKYxETS2pR9ZiDh0O0aOWn0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BUJtAKB2tz04LhkCsDWBjgTTymU4U3Zcdm+RDYawfxQ=";
   };
 
+  strictDeps = true;
+  enableParallelBuilding = true;
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [ autoreconfHook ];
+
+  configureFlags = [
+    "CC_FOR_BUILD=cc"
+  ];
+
   doCheck = true;
+  enableParallelChecking = true;
 
-  meta = with lib; {
+  meta = {
     description = "Tiny Racket for Scripting";
     mainProgram = "zuo";
     homepage = "https://github.com/racket/zuo";
-    license = licenses.mit;
-    platforms = platforms.all;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.RossSmyth ];
   };
-}
+})
