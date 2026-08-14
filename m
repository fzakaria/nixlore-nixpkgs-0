From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] scala-cli: test the final package
Date: Fri, 14 Aug 2026 21:12:48 +0000
Message-ID: <552789.patch.59179e1e42fa@nixpkgs.nixlore.dev>
In-Reply-To: <552789@nixpkgs.nixlore.dev>
References: <552789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552789/commits/59179e1e42fa7c1d18095f968341d082793b4b26
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking scala-cli as a function argument meant
scala-cli.overrideAttrs (...).tests.version built and passed against the
unmodified top-level package, so the test could never fail for an
override.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sc/scala-cli/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scala-cli/package.nix b/pkgs/by-name/sc/scala-cli/package.nix
index e0c66ca84152..8b55e0d2dd84 100644
--- a/pkgs/by-name/sc/scala-cli/package.nix
+++ b/pkgs/by-name/sc/scala-cli/package.nix
@@ -10,7 +10,6 @@
   callPackage,
   jre,
   testers,
-  scala-cli,
 }:
 
 let
@@ -20,7 +19,7 @@ let
 
   platforms = builtins.attrNames assets;
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname version;
   nativeBuildInputs = [
     installShellFiles
@@ -101,8 +100,8 @@ stdenv.mkDerivation {
     };
 
     tests.version = testers.testVersion {
-      package = scala-cli;
+      package = finalAttrs.finalPackage;
       command = "scala-cli version --offline";
     };
   };
-}
+})
