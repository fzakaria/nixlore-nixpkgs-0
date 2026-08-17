From: "Dmitry" <dmezhnov@greet-go.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-dart-application: pass pubspec.lock as a store path
Date: Mon, 17 Aug 2026 12:23:36 +0000
Message-ID: <553638.patch.945be9788a5a@nixpkgs.nixlore.dev>
In-Reply-To: <553638@nixpkgs.nixlore.dev>
References: <553638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553638/commits/945be9788a5ad7cd47fd8436ab1e5d7d7d6a80c3
X-GitHub-Login: dmezhnov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lock was handed to the build with passAsFile, which Nix ignores when
__structuredAttrs is enabled: pubspecLockFile then reaches the builder as the
JSON itself, $pubspecLockFilePath is unset, and preConfigure runs
"ln -sf \"\" pubspec.lock", so the build dies in configurePhase with

    ln: failed to create symbolic link pubspec.lock -> : No such file or directory

Write the JSON with writeText and link that store path instead. This behaves the
same with and without structured attributes, and it lets dart and flutter
packages set __structuredAttrs = true, which nixpkgs-vet requires of every new
top-level package - none of the 46 buildFlutterApplication and 11
buildDartApplication users in the tree can set it today.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/build-support/dart/build-dart-application/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
index a1233007414c..19b35deda861 100644
--- a/pkgs/build-support/dart/build-dart-application/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/default.nix
@@ -82,7 +82,7 @@ lib.extendMkDerivation {
     let
       generators = callPackage ./generators.nix { inherit dart; } { buildDrvArgs = args; };
 
-      pubspecLockFile = builtins.toJSON pubspecLock;
+      pubspecLockFile = writeText "pubspec.lock" (builtins.toJSON pubspecLock);
       pubspecLockData = pub2nix.readPubspecLock {
         inherit
           src
@@ -194,15 +194,13 @@ lib.extendMkDerivation {
           builtins.attrValues pubspecLockData.dependencySources;
 
       preConfigure = args.preConfigure or "" + ''
-        ln -sf "$pubspecLockFilePath" pubspec.lock
+        ln -sf "$pubspecLockFile" pubspec.lock
       '';
 
       # When stripping, it seems some ELF information is lost and the dart VM cli
       # runs instead of the expected program. Don't strip if it's an exe output.
       dontStrip = args.dontStrip or (dartOutputType == "exe");
 
-      passAsFile = [ "pubspecLockFile" ];
-
       passthru = {
         pubspecLock = pubspecLockData;
       }
