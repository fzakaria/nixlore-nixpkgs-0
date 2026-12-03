From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pstree: 2.39 -> 2.40
Date: Thu, 03 Dec 2026 01:27:24 +0000
Message-ID: <596879.patch.45c650176a2f@nixpkgs.nixlore.dev>
In-Reply-To: <596879@nixpkgs.nixlore.dev>
References: <596879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596879/commits/45c650176a2fa337704f2a0390a081ec02613b6f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the author's github repo. Use gpl3 (previous license notice did not
specify the version).
---
 pkgs/by-name/ps/pstree/package.nix | 34 ++++++++++++------------------
 1 file changed, 13 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ps/pstree/package.nix b/pkgs/by-name/ps/pstree/package.nix
index c95232211241..6c712415c898 100644
--- a/pkgs/by-name/ps/pstree/package.nix
+++ b/pkgs/by-name/ps/pstree/package.nix
@@ -1,42 +1,34 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pstree";
-  version = "2.39";
+  version = "2.40";
 
-  src = fetchurl {
-    urls = [
-      "https://distfiles.macports.org/${pname}/${pname}-${version}.tar.gz"
-      "https://fossies.org/linux/misc/${pname}-${version}.tar.gz"
-      "ftp://ftp.thp.uni-duisburg.de/pub/source/${pname}-${version}.tar.gz"
-    ];
-    sha256 = "17s7v15c4gryjpi11y1xq75022nkg4ggzvjlq2dkmyg67ssc76vw";
+  src = fetchFromGitHub {
+    owner = "FredHucht";
+    repo = "pstree";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zp0HvpCyjY1PisXjPcsjZTpx2nIWSsKYhcwt1TaohxQ=";
   };
 
-  sourceRoot = ".";
-  buildPhase = ''
-    runHook preBuild
-    $CC $NIX_CFLAGS -o pstree pstree.c
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
-    install -Dm0555 ${pname} -t $out/bin
-    install -Dm0444 ${pname}.1 -t $out/share/man/man1
+    install -Dm0555 pstree -t $out/bin
+    install -Dm0444 pstree.1 -t $out/share/man/man1
     runHook postInstall
   '';
 
   meta = {
     description = "Show the set of running processes as a tree";
-    license = lib.licenses.gpl2;
+    homepage = "https://github.com/FredHucht/pstree";
+    license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.booxter ];
     platforms = lib.platforms.unix;
     priority = 10; # Prefer psmisc, which also provides pstree on Linux.
     mainProgram = "pstree";
   };
-}
+})
