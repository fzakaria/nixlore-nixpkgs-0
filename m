From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/39] build{Dart,Flutter}Application: make extraWrapProgramArgs a list and handle it in a cleaner way
Date: Sun, 13 Sep 2026 16:10:29 +0000
Message-ID: <562933.patch.3650b5b0e867@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/3650b5b0e86734bd72216a1c610798ddef06ab53
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/build-dart-application/default.nix            |  2 +-
 .../build-dart-application/hooks/dart-fixup-hook.sh    |  6 ++----
 .../build-support/build-flutter-application.nix        | 10 ++++++----
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index 9fd75cbd230b..2c4ab66e2ab3 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -64,7 +64,7 @@ lib.extendMkDerivation {
           null,
 
       runtimeDependencies ? [ ],
-      extraWrapProgramArgs ? "",
+      extraWrapProgramArgs ? [ ],
 
       autoPubspecLock ? null,
       pubspecLock ?
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
index 60bd74871c92..698a1f610958 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
+++ b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
@@ -18,14 +18,12 @@ dartFixupHook() {
         wrapProgramArgs+=(--suffix LD_LIBRARY_PATH : \"$APPLICATION_LD_LIBRARY_PATH\")
     fi
 
-    if [[ ! -z "$extraWrapProgramArgs" ]]; then
-        wrapProgramArgs+=("$extraWrapProgramArgs")
-    fi
+    wrapProgramArgs+=("${extraWrapProgramArgs[@]}")
 
     if [ ${#wrapProgramArgs[@]} -ne 0 ]; then
         for f in "$out"/bin/*; do
             echo "Wrapping $f..."
-            eval "wrapProgram \"$f\" ${wrapProgramArgs[@]}"
+            wrapProgram "$f" "${wrapProgramArgs[@]}"
         done
     fi
 
diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index b98c93c359f2..1610dae29707 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -49,7 +49,7 @@ lib.extendMkDerivation {
       pubGetScript ? null,
       flutterBuildFlags ? [ ],
       targetFlutterPlatform ? "linux",
-      extraWrapProgramArgs ? "",
+      extraWrapProgramArgs ? [ ],
       flutterMode ? null,
       ...
     }:
@@ -246,9 +246,11 @@ lib.extendMkDerivation {
           '';
 
         dontWrapGApps = true;
-        extraWrapProgramArgs = ''
-          ''${gappsWrapperArgs[@]} \
-          ${extraWrapProgramArgs}
+
+        inherit extraWrapProgramArgs;
+
+        preFixup = ''
+          extraWrapProgramArgs=("''${gappsWrapperArgs[@]}" "''${extraWrapProgramArgs[@]}")
         '';
       };
 
