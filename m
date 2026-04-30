From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shunit2: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 22:31:12 +0000
Message-ID: <515214.patch.1d2662ade972@nixpkgs.nixlore.dev>
In-Reply-To: <515214@nixpkgs.nixlore.dev>
References: <515214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515214/commits/1d2662ade97227fd3c72b3e532c0acdd4316ccd2
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapProgram with PATH covers the runtime input list. The hardcoded
\`/usr/bin/od\` reference (previously rewritten by resholve's fix
directive) is now baked in via substituteInPlace. The fake.function
list (oneTimeSetUp/tearDown/etc) was only resholve's static-analysis
hint; runtime behavior is unaffected.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 pkgs/by-name/sh/shunit2/package.nix | 105 +++++++++-------------------
 1 file changed, 34 insertions(+), 71 deletions(-)

diff --git a/pkgs/by-name/sh/shunit2/package.nix b/pkgs/by-name/sh/shunit2/package.nix
index ad4619f63c69..508f2664be6f 100644
--- a/pkgs/by-name/sh/shunit2/package.nix
+++ b/pkgs/by-name/sh/shunit2/package.nix
@@ -1,30 +1,52 @@
 {
-  lib,
-  resholve,
-  fetchFromGitHub,
-  bash,
   coreutils,
-  gnused,
-  gnugrep,
+  fetchFromGitHub,
   findutils,
+  gnugrep,
+  gnused,
+  lib,
+  makeWrapper,
   ncurses,
+  stdenvNoCC,
 }:
 
-resholve.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shunit2";
   version = "2.1.8";
 
   src = fetchFromGitHub {
     owner = "kward";
     repo = "shunit2";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-IZHkgkVqzeh+eEKCDJ87sqNhSA+DU6kBCNDdQaUEeiM=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch = ''
+    substituteInPlace shunit2 \
+      --replace-fail '/usr/bin/od' '${coreutils}/bin/od'
+  '';
+
   installPhase = ''
-    mkdir -p $out/bin/
-    cp ./shunit2 $out/bin/shunit2
-    chmod +x $out/bin/shunit2
+    runHook preInstall
+
+    install -Dm0755 shunit2 $out/bin/shunit2
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/shunit2 \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          findutils
+          gnugrep
+          gnused
+          ncurses
+        ]
+      }
   '';
 
   doInstallCheck = true;
@@ -32,65 +54,6 @@ resholve.mkDerivation rec {
     $out/bin/shunit2
   '';
 
-  solutions = {
-    shunit = {
-      # Caution: see __SHUNIT_CMD_ECHO_ESC before changing
-      interpreter = "${bash}/bin/sh";
-      scripts = [ "bin/shunit2" ];
-      inputs = [
-        coreutils
-        gnused
-        gnugrep
-        findutils
-        ncurses
-      ];
-      # resholve's Nix API is analogous to the CLI flags
-      # documented in 'man resholve'
-      fake = {
-        # "missing" functions shunit2 expects the user to declare
-        function = [
-          "oneTimeSetUp"
-          "oneTimeTearDown"
-          "setUp"
-          "tearDown"
-          "suite"
-          "noexec"
-        ];
-        # shunit2 is both bash and zsh compatible, and in
-        # some zsh-specific code it uses this non-bash builtin
-        builtin = [ "setopt" ];
-      };
-      fix = {
-        # stray absolute path; make it resolve from coreutils
-        "/usr/bin/od" = true;
-        /*
-          Caution: this one is contextually debatable. shunit2
-          sets this variable after testing whether `echo -e test`
-          yields `test` or `-e test`. Since we're setting the
-          interpreter, we can pre-test this. But if we go fiddle
-          the interpreter later, I guess we _could_ break it.
-        */
-        "$__SHUNIT_CMD_ECHO_ESC" = [ "echo -e" ];
-        "$SHUNIT_CMD_TPUT" = [ "tput" ]; # from ncurses
-      };
-      keep = {
-        # dynamically defined in shunit2:_shunit_mktempFunc
-        eval = [
-          "shunit_condition_"
-          "_shunit_test_"
-          "_shunit_prepForSourcing"
-        ];
-
-        # dynamic based on CLI flag
-        "$_SHUNIT_LINENO_" = true;
-      };
-      execer = [
-        # drop after https://github.com/abathur/binlore/issues/2
-        "cannot:${ncurses}/bin/tput"
-      ];
-    };
-  };
-
   meta = {
     homepage = "https://github.com/kward/shunit2";
     description = "XUnit based unit test framework for Bourne based shell scripts";
@@ -102,4 +65,4 @@ resholve.mkDerivation rec {
     platforms = lib.platforms.unix;
     mainProgram = "shunit2";
   };
-}
+})
