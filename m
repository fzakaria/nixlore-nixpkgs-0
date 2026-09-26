From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] php: fix cross build
Date: Sat, 26 Sep 2026 06:09:24 +0000
Message-ID: <567068.patch.d80a35c1007a@nixpkgs.nixlore.dev>
In-Reply-To: <567068@nixpkgs.nixlore.dev>
References: <567068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567068/commits/d80a35c1007ae26edb87d9152e15b2810aa749f3
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 10 ++++++++++
 pkgs/top-level/php-packages.nix               | 10 +++++++---
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 6f00169e38f4..61592923aaf5 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -7,6 +7,7 @@ let
       callPackage,
       lib,
       stdenv,
+      buildPackages,
       nixosTests,
       tests,
       fetchurl,
@@ -298,6 +299,11 @@ let
             ++ lib.optionals (!zendSignalsSupport) [ "--disable-zend-signals" ]
             ++ lib.optional zendMaxExecutionTimersSupport "--enable-zend-max-execution-timers"
 
+            # Cross
+            ++
+              lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+                "ac_cv_prog_BUILD_CC=${lib.getBin buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
+
             # Sendmail
             ++ [ "PROG_SENDMAIL=${system-sendmail}/bin/sendmail" ];
 
@@ -369,6 +375,10 @@ let
             ]
             ++ extraPatches;
 
+          postPatch = lib.optionalString (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) ''
+            substituteInPlace pear/Makefile.frag --replace-fail '$(top_builddir)/sapi/cli/php' "${lib.getExe buildPackages.php}"
+          '';
+
           separateDebugInfo = true;
 
           outputs = [
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 24a07f88d3ce..0deae46dcf9a 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  buildPackages,
   config,
   callPackages,
   lib,
@@ -35,7 +36,6 @@
   bison,
   re2c,
   readline,
-  rsync,
   sqlite,
   unixodbc,
   uwimap,
@@ -192,7 +192,7 @@ lib.makeScope pkgs.newScope (
             mkdir -p $out/lib/php/extensions
             cp modules/${extName}.so $out/lib/php/extensions/${extName}.so
             mkdir -p $dev/include
-            ${rsync}/bin/rsync -r --filter="+ */" \
+            ${buildPackages.rsync}/bin/rsync -r --filter="+ */" \
                                   --filter="+ *.h" \
                                   --filter="- *" \
                                   --prune-empty-dirs \
@@ -833,7 +833,11 @@ lib.makeScope pkgs.newScope (
               ++ lib.optional (
                 !stdenv.hostPlatform.isDarwin && lib.meta.availableOn stdenv.hostPlatform valgrind
               ) valgrind.dev;
-              configureFlags = lib.optional php.ztsSupport "--disable-opcache-jit";
+              configureFlags =
+                lib.optional php.ztsSupport "--disable-opcache-jit"
+                ++
+                  lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+                    "ac_cv_prog_BUILD_CC=${lib.getBin buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
               zendExtension = true;
               postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
                 # Tests are flaky on darwin
