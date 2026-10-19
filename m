From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] criterion: modernize passthru version tester
Date: Mon, 19 Oct 2026 12:36:28 +0000
Message-ID: <575983.patch.41bb0fe3ce92@nixpkgs.nixlore.dev>
In-Reply-To: <575983@nixpkgs.nixlore.dev>
References: <575983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575983/commits/41bb0fe3ce92744de2c1b54880cb9776d77a3ffd
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/criterion/package.nix           |  4 +++-
 pkgs/by-name/cr/criterion/tests/001-version.nix | 15 +++++++++------
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
index d410bff689d5..bab72b051b3c 100644
--- a/pkgs/by-name/cr/criterion/package.nix
+++ b/pkgs/by-name/cr/criterion/package.nix
@@ -101,7 +101,9 @@ stdenv.mkDerivation (finalAttrs: {
     };
     version =
       let
-        tester = callPackage ./tests/001-version.nix { };
+        tester = callPackage ./tests/001-version.nix {
+          criterion = finalAttrs.finalPackage;
+        };
       in
       testers.testVersion {
         package = criterion;
diff --git a/pkgs/by-name/cr/criterion/tests/001-version.nix b/pkgs/by-name/cr/criterion/tests/001-version.nix
index e9cf7278a370..724ff1b3dcd5 100644
--- a/pkgs/by-name/cr/criterion/tests/001-version.nix
+++ b/pkgs/by-name/cr/criterion/tests/001-version.nix
@@ -3,9 +3,13 @@
   pkg-config,
   criterion,
 }:
-stdenv.mkDerivation rec {
-  name = "version-tester";
+stdenv.mkDerivation {
+  pname = "version-tester";
   inherit (criterion) version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = ./test_dummy.c;
 
   dontUnpack = true;
@@ -13,13 +17,12 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildPhase = ''
-    cc -o ${name} $src `pkg-config --libs criterion`
+    cc -o version-tester $src `pkg-config --libs criterion`
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp ${name} $out/bin/${name}
+    install -Dm477 version-tester -t $out/bin
   '';
 
-  meta.mainProgram = name;
+  meta.mainProgram = "version-tester";
 }
