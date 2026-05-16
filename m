From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftformat: add package test
Date: Sat, 16 May 2026 14:27:42 +0000
Message-ID: <520946.patch.a5b14cd5ebcc@nixpkgs.nixlore.dev>
In-Reply-To: <520946@nixpkgs.nixlore.dev>
References: <520946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520946/commits/a5b14cd5ebcc1fa0f88c9977e07b3f668d5468e3
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftformat/package.nix | 38 +++++++++++++++++++++++--
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swiftformat/package.nix b/pkgs/by-name/sw/swiftformat/package.nix
index 08a57e6cdd4c..2d44cd06482a 100644
--- a/pkgs/by-name/sw/swiftformat/package.nix
+++ b/pkgs/by-name/sw/swiftformat/package.nix
@@ -1,20 +1,21 @@
 {
   lib,
   fetchFromGitHub,
+  runCommand,
   swift,
   swiftpm,
   versionCheckHook,
   nix-update-script,
 }:
 
-swift.stdenv.mkDerivation rec {
+swift.stdenv.mkDerivation (finalAttrs: {
   pname = "swiftformat";
   version = "0.61.1";
 
   src = fetchFromGitHub {
     owner = "nicklockwood";
     repo = "SwiftFormat";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-h0d/vdoKZuYJkMO+TmFFgomaSVA94P+MKclSlBlIleE=";
   };
 
@@ -34,6 +35,37 @@ swift.stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = nix-update-script { };
+
+    tests.format =
+      runCommand "swiftformat-test-format"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          export CACHE_DIR=$(mktemp -d)
+          printf "class Test{\nvar a:Int=1;;\n}" > test.swift
+          swiftformat --cache $CACHE_DIR --swiftversion 5.8 --indent 2 test.swift 2> stderr.txt
+
+          grep -Fxq "Running SwiftFormat..." stderr.txt
+          grep -Fxq "1/1 files formatted." stderr.txt
+
+          cat > expected.swift <<'EOF'
+          class Test {
+            var a: Int = 1
+          }
+          EOF
+
+          cmp expected.swift test.swift
+
+          swiftformat --cache $CACHE_DIR --swiftversion 5.8 --indent 2 test.swift 2> stderr.txt
+
+          grep -Fxq "Running SwiftFormat..." stderr.txt
+          grep -Fxq "0/1 files formatted." stderr.txt
+
+          cmp expected.swift test.swift
+
+          touch $out
+        '';
   };
 
   meta = {
@@ -46,4 +78,4 @@ swift.stdenv.mkDerivation rec {
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
