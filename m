From: "commitmaniac" <201806046+commitmaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pngcheck: 3.0.2 -> 4.0.1
Date: Sun, 31 Aug 2025 06:43:38 +0000
Message-ID: <438821.patch.8ceb12357abe@nixpkgs.nixlore.dev>
In-Reply-To: <438821@nixpkgs.nixlore.dev>
References: <438821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438821/commits/8ceb12357abe8f37f9ab18796ee8b25181a21dc4
X-GitHub-Login: commitmaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngcheck/package.nix | 37 +++++++++-------------------
 1 file changed, 11 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/pn/pngcheck/package.nix b/pkgs/by-name/pn/pngcheck/package.nix
index 3d41663e4347..a22b257973d6 100644
--- a/pkgs/by-name/pn/pngcheck/package.nix
+++ b/pkgs/by-name/pn/pngcheck/package.nix
@@ -1,44 +1,29 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  cmake,
   zlib,
-  installShellFiles,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pngcheck";
-  version = "3.0.2";
+  version = "4.0.1";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/png-mng/pngcheck-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-DX4mLyQRb93yhHqM61yS2fXybvtC6f/2PsK7dnYTHKc=";
+  src = fetchFromGitHub {
+    owner = "pnggroup";
+    repo = "pngcheck";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-1cBcSCkiJmHVgYVCY5Em1UtiyAXgd6djEAChrXptTQM=";
   };
 
-  hardeningDisable = [ "format" ];
-
-  postPatch = ''
-    substituteInPlace $makefile \
-      --replace "gcc" "$CC"
-  '';
-
-  makefile = "Makefile.unx";
-
-  nativeBuildInputs = [ installShellFiles ];
-
+  nativeBuildInputs = [ cmake ];
   buildInputs = [ zlib ];
 
-  installPhase = ''
-    runHook preInstall
-    installBin pngcheck
-    installManPage $pname.1
-    runHook postInstall
-  '';
-
   meta = {
-    homepage = "https://pmt.sourceforge.net/pngcrush";
+    homepage = "https://www.libpng.org/pub/png/apps/pngcheck.html";
     description = "Verifies the integrity of PNG, JNG and MNG files";
-    license = lib.licenses.free;
+    license = lib.licenses.hpnd;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ starcraft66 ];
     mainProgram = "pngcheck";
