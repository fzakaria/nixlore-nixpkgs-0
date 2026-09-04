From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trealla: 2.106.1 -> 3.9.39
Date: Fri, 04 Sep 2026 15:21:18 +0000
Message-ID: <559932.patch.9f67ca179b07@nixpkgs.nixlore.dev>
In-Reply-To: <559932@nixpkgs.nixlore.dev>
References: <559932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559932/commits/9f67ca179b07480245a7d66ebf53600fa3c5810d
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trealla/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/tr/trealla/package.nix b/pkgs/by-name/tr/trealla/package.nix
index 6d04d20340dc..b274f1f6e488 100644
--- a/pkgs/by-name/tr/trealla/package.nix
+++ b/pkgs/by-name/tr/trealla/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   libffi,
+  nix-update-script,
   openssl,
   readline,
   stdenv,
@@ -23,20 +24,20 @@ assert lib.elem lineEditingLibrary [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "trealla";
-  version = "2.106.1";
+  version = "3.9.39";
 
   src = fetchFromGitHub {
     owner = "trealla-prolog";
     repo = "trealla";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-21moIBYPAH9MF6NBfZRrnKMuQsFpLI+gxxe0kkoLDII=";
+    hash = "sha256-yfulQuwR3DgZk7ZUrVdqs09uZOcRmrTkZuU45Sw/f/o=";
   };
 
   postPatch = ''
-    substituteInPlace Makefile \
-      --replace '-I/usr/local/include' "" \
-      --replace '-L/usr/local/lib' "" \
-      --replace 'GIT_VERSION :=' 'GIT_VERSION ?='
+    substituteInPlace GNUmakefile \
+      --replace-fail '-I/usr/local/include' "" \
+      --replace-fail '-I/usr/local/opt/libffi/include' "" \
+      --replace-fail '-L/usr/local/lib' ""
   '';
 
   nativeBuildInputs = [ xxd ];
@@ -50,20 +51,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  env.LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+
   makeFlags = [
     "GIT_VERSION=\"v${finalAttrs.version}\""
+    "PREFIX=$(out)"
   ]
   ++ lib.optionals (lineEditingLibrary == "isocline") [ "ISOCLINE=1" ]
   ++ lib.optionals (!enableFFI) [ "NOFFI=1" ]
   ++ lib.optionals (!enableSSL) [ "NOSSL=1" ]
-  ++ lib.optionals enableThreads [ "THREADS=1" ];
+  ++ lib.optionals (!enableThreads) [ "NOTHREADS=1" ];
 
   enableParallelBuilding = true;
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 -t $out/bin tpl
-    runHook postInstall
+  postInstall = ''
+    find $out/share/trealla/library -type f \
+      \( -name '*.c' -o -name '*.d' -o -name '*.o' \) -delete
   '';
 
   doCheck = !valgrind.meta.broken;
@@ -71,6 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
   checkFlags = [ "test" ] ++ lib.optionals checkLeaks [ "leaks" ];
 
   passthru = {
+    updateScript = nix-update-script { };
+
     tests = {
       version = testers.testVersion {
         package = finalAttrs.finalPackage;
