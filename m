From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] importNpmLock.buildNodeModules: Add `importNpmLockArgs`
Date: Thu, 21 May 2026 10:16:07 +0000
Message-ID: <522607.patch.40b80e88dad4@nixpkgs.nixlore.dev>
In-Reply-To: <522607@nixpkgs.nixlore.dev>
References: <522607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522607/commits/40b80e88dad4b8ea46c709aebc5873f1caf91db9
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows passing arbitrary extra arguments (such as `fetcherOpts`) to the inner `importNpmLock`
call of `buildNodeModules`.
---
 doc/languages-frameworks/javascript.section.md      |  3 +++
 pkgs/build-support/node/import-npm-lock/default.nix | 10 +++++++---
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index ea7e4c6316ce..a9d72327718c 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -270,6 +270,9 @@ It accepts an argument with the following attributes:
 `packageLock` (Attrset; optional)
 : Parsed contents of `package-lock.json`, as returned `lib.importJSON ./my-package-lock.json`. If not specified, the `package-lock.json` in `npmRoot` is used.
 
+`importNpmLockArgs` (Attrset; optional)
+: Extra arguments passed to `importNpmLock`
+
 `derivationArgs` (`mkDerivation` attrset; optional)
 : Arguments passed to `stdenv.mkDerivation`
 
diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index e52f10a9cd40..3e454461bc3a 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -185,6 +185,7 @@ lib.fix (self: {
       packageLock ? importJSON (npmRoot + "/package-lock.json"),
       nodejs,
       derivationArgs ? { },
+      importNpmLockArgs ? { },
     }:
     let
       # Backwards compatibility: if derivationArgs contains passAsFile,
@@ -198,9 +199,12 @@ lib.fix (self: {
 
         dontUnpack = true;
 
-        npmDeps = self.importNpmLock {
-          inherit npmRoot package packageLock;
-        };
+        npmDeps = self.importNpmLock (
+          importNpmLockArgs
+          // {
+            inherit npmRoot package packageLock;
+          }
+        );
 
         package = toJSON package;
         packageLock = toJSON packageLock;
