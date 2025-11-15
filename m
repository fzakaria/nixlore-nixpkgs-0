From: "Jhony Angulo" <leohjaf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fish: ensure pexpect available for tests
Date: Sat, 15 Nov 2025 01:08:58 +0000
Message-ID: <461779.patch.34ce8ffb49aa@nixpkgs.nixlore.dev>
In-Reply-To: <461779@nixpkgs.nixlore.dev>
References: <461779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461779/commits/34ce8ffb49aa38c69483f5584d0fe7881e2bd81a
X-GitHub-Login: jeafleohj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fish/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 38d808c899ac..58f5a427b4b4 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -147,6 +147,7 @@ let
       test $fenv_status -eq 0
     end # fenv
   '';
+  testPython = python3.withPackages (ps: [ ps.pexpect ]);
 
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -317,6 +318,7 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = ''
     patchShebangs ./build_tools/git_version_gen.sh
     patchShebangs ./tests/test_driver.py
+    substituteInPlace ./tests/test_driver.py --replace-warn '"python3",' '"${testPython}/bin/python3",'
   ''
   + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     export CMAKE_PREFIX_PATH=
@@ -336,7 +338,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     coreutils
     glibcLocales
-    (python3.withPackages (ps: [ ps.pexpect ]))
+    testPython
     procps
     sphinx
   ]
@@ -350,6 +352,7 @@ stdenv.mkDerivation (finalAttrs: {
   checkTarget = "fish_run_tests";
   preCheck = ''
     export TERMINFO="${ncurses}/share/terminfo"
+    export PATH=${testPython}/bin:$PATH
   '';
 
   nativeInstallCheckInputs = [
