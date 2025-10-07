From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] frog: move test into it
Date: Tue, 07 Oct 2025 19:29:39 +0000
Message-ID: <449618.patch.f30f10c058c0@nixpkgs.nixlore.dev>
In-Reply-To: <449618@nixpkgs.nixlore.dev>
References: <449618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449618/commits/f30f10c058c0d8caace9509e814ccd43c22ac254
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frog/package.nix              |  2 ++
 pkgs/by-name/fr/frog/test.nix                 | 26 +++++++++++++++++++
 .../libraries/languagemachines/packages.nix   |  2 +-
 .../libraries/languagemachines/test.nix       | 26 -------------------
 4 files changed, 29 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/fr/frog/test.nix
 delete mode 100644 pkgs/development/libraries/languagemachines/test.nix

diff --git a/pkgs/by-name/fr/frog/package.nix b/pkgs/by-name/fr/frog/package.nix
index 6c8b52841c9b..fe7369dd71d3 100644
--- a/pkgs/by-name/fr/frog/package.nix
+++ b/pkgs/by-name/fr/frog/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   gitUpdater,
+  callPackage,
   autoreconfHook,
   bzip2,
   libtar,
@@ -61,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
+    tests.simple = callPackage ./test.nix { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/fr/frog/test.nix b/pkgs/by-name/fr/frog/test.nix
new file mode 100644
index 000000000000..7b624e85f306
--- /dev/null
+++ b/pkgs/by-name/fr/frog/test.nix
@@ -0,0 +1,26 @@
+{
+  runCommand,
+  frog,
+}:
+
+runCommand "frog-test" { } ''
+  ${frog}/bin/frog >$out <<EOF
+  Dit is een test
+
+  EOF
+  echo "Frog output:"
+  cat $out
+
+  expected () {
+    echo "Test expectation failed: $@"
+    exit 1
+  }
+
+  lines="$(wc -l $out | awk '{print $1}')"
+  test 5 = $lines || expected "Five lines of output"
+  grep "is" $out | grep "zijn" >/dev/null || expected "Stemming works"
+  grep "een" $out | grep "onbep" >/dev/null || expected "Tagging works"
+
+  deps="$(echo $(awk 'BEGIN { FS = "\t*" } ; {print $1 " -> " $9 "; "}' <$out))"
+  test "1 -> 2; 2 -> 0; 3 -> 4; 4 -> 2; -> ;" = "$deps" || expected "Dependency parsing works"
+''
diff --git a/pkgs/development/libraries/languagemachines/packages.nix b/pkgs/development/libraries/languagemachines/packages.nix
index afd9d5c2f1fd..9fccc23f1eee 100644
--- a/pkgs/development/libraries/languagemachines/packages.nix
+++ b/pkgs/development/libraries/languagemachines/packages.nix
@@ -14,5 +14,5 @@ in
   frog = pkgs.frog;
   frogdata = pkgs.frogdata;
 
-  test = callPackage ./test.nix { };
+  test = pkgs.frog.tests.simple;
 }
diff --git a/pkgs/development/libraries/languagemachines/test.nix b/pkgs/development/libraries/languagemachines/test.nix
deleted file mode 100644
index 57965a758311..000000000000
--- a/pkgs/development/libraries/languagemachines/test.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  runCommand,
-  languageMachines,
-}:
-
-runCommand "frog-test" { } ''
-  ${languageMachines.frog}/bin/frog >$out <<EOF
-  Dit is een test
-
-  EOF
-  echo "Frog output:"
-  cat $out
-
-  expected () {
-    echo "Test expectation failed: $@"
-    exit 1
-  }
-
-  lines="$(wc -l $out | awk '{print $1}')"
-  test 5 = $lines || expected "Five lines of output"
-  grep "is" $out | grep "zijn" >/dev/null || expected "Stemming works"
-  grep "een" $out | grep "onbep" >/dev/null || expected "Tagging works"
-
-  deps="$(echo $(awk 'BEGIN { FS = "\t*" } ; {print $1 " -> " $9 "; "}' <$out))"
-  test "1 -> 2; 2 -> 0; 3 -> 4; 4 -> 2; -> ;" = "$deps" || expected "Dependency parsing works"
-''
