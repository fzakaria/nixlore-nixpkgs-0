From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yices: 2.6.5 -> 2.7.0
Date: Sun, 24 Aug 2025 08:40:45 +0000
Message-ID: <436408.patch.40b17486d6b4@nixpkgs.nixlore.dev>
In-Reply-To: <436408@nixpkgs.nixlore.dev>
References: <436408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436408/commits/40b17486d6b48430ba3509fc98e0fb7584dfad1b
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yi/yices/package.nix | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/yi/yices/package.nix b/pkgs/by-name/yi/yices/package.nix
index d47da8915619..729d88f294d3 100644
--- a/pkgs/by-name/yi/yices/package.nix
+++ b/pkgs/by-name/yi/yices/package.nix
@@ -7,23 +7,31 @@
   gperf,
   autoreconfHook,
   libpoly,
+  ncurses5,
 }:
 
 let
   gmp-static = gmp.override { withStatic = true; };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "yices";
-  version = "2.6.5";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "SRI-CSL";
     repo = "yices2";
-    rev = "Yices-${version}";
-    hash = "sha256-/sKyHkFW5I5kojNIRPEKojzTvfRZiyVIN5VlBIbAV7k=";
+    tag = "yices-${finalAttrs.version}";
+    hash = "sha256-siyepgxqKWRyO4+SB95lmhJ98iDubk0R0ErEJdSsM8o=";
   };
 
-  postPatch = "patchShebangs tests/regress/check.sh";
+  postPatch = ''
+    patchShebangs tests/regress/check.sh
+  ''
+  # operation not permitted
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace utils/make_source_version \
+      --replace-fail '"/usr/bin/mktemp -t out"' "mktemp"
+  '';
 
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [
@@ -41,6 +49,8 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   doCheck = true;
 
+  nativeCheckInputs = [ ncurses5 ];
+
   meta = with lib; {
     description = "High-performance theorem prover and SMT solver";
     homepage = "https://yices.csl.sri.com";
@@ -48,4 +58,4 @@ stdenv.mkDerivation rec {
     platforms = with platforms; linux ++ darwin;
     maintainers = with maintainers; [ thoughtpolice ];
   };
-}
+})
