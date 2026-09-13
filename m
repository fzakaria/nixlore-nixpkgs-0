From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/39] build{Dart,Flutter}Application: add backward compatibility for extraWrapProgramArgs
Date: Sun, 13 Sep 2026 16:10:30 +0000
Message-ID: <562933.patch.41c2e63732f0@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/41c2e63732f0bfb165dd157ec7018222868ee5ed
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/build-dart-application/default.nix   | 21 ++++++++++++++++++-
 .../build-flutter-application.nix             | 15 ++++++++++++-
 2 files changed, 34 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index 2c4ab66e2ab3..c6b017584ebf 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -87,7 +87,26 @@ lib.extendMkDerivation {
       ...
     }:
     let
-      generators = callPackage ./generators.nix { inherit dart; } { buildDrvArgs = args; };
+      extraWrapProgramArgs =
+        if lib.types.str.check extraWrapProgramArgs then
+          lib.warn "Passing a string to extraWrapProgramArgs is deprecated, use a list of arguments instead" (
+            lib.splitStringBy (
+              _prev: cur:
+              builtins.elem cur [
+                " "
+                "\t"
+                "\n"
+              ]
+            ) false (lib.trim extraWrapProgramArgs)
+          )
+        else
+          extraWrapProgramArgs;
+
+      generators = callPackage ./generators.nix { inherit dart; } {
+        buildDrvArgs = args // {
+          inherit extraWrapProgramArgs;
+        };
+      };
 
       pubspecLockFile = builtins.toJSON pubspecLock;
       pubspecLockData = pub2nix.readPubspecLock {
diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index 1610dae29707..06514735c87a 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -247,7 +247,20 @@ lib.extendMkDerivation {
 
         dontWrapGApps = true;
 
-        inherit extraWrapProgramArgs;
+        extraWrapProgramArgs =
+          if lib.types.str.check extraWrapProgramArgs then
+            lib.warn "Passing a string to extraWrapProgramArgs is deprecated, use a list of arguments instead" (
+              lib.splitStringBy (
+                _prev: cur:
+                builtins.elem cur [
+                  " "
+                  "\t"
+                  "\n"
+                ]
+              ) false (lib.trim extraWrapProgramArgs)
+            )
+          else
+            extraWrapProgramArgs;
 
         preFixup = ''
           extraWrapProgramArgs=("''${gappsWrapperArgs[@]}" "''${extraWrapProgramArgs[@]}")
