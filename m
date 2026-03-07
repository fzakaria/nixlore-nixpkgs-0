From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fio: run unit tests during checkPhase
Date: Sat, 07 Mar 2026 04:52:25 +0000
Message-ID: <497450.patch.db6eb61d6cb7@nixpkgs.nixlore.dev>
In-Reply-To: <497450@nixpkgs.nixlore.dev>
References: <497450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497450/commits/db6eb61d6cb77258beed7e55f01a6272f2f543fe
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fio/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/fi/fio/package.nix b/pkgs/by-name/fi/fio/package.nix
index 741373c2e39c..7ae6aa9b3592 100644
--- a/pkgs/by-name/fi/fio/package.nix
+++ b/pkgs/by-name/fi/fio/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   libaio,
   pkg-config,
+  cunit,
   python3,
   zlib,
   withGnuplot ? false,
@@ -34,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    cunit
     python3
     zlib
   ]
@@ -76,6 +78,16 @@ stdenv.mkDerivation (finalAttrs: {
     wrapPythonProgramsIn "$out/bin" "$out ''${pythonPath[*]}"
   '';
 
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    ./unittests/unittest
+
+    runHook postCheck
+  '';
+
   meta = {
     description = "Flexible IO Tester - an IO benchmark tool";
     homepage = "https://git.kernel.dk/cgit/fio/";
