From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] sbt: add a passthru test
Date: Fri, 14 Aug 2026 21:12:01 +0000
Message-ID: <552788.patch.75f0cb85baf8@nixpkgs.nixlore.dev>
In-Reply-To: <552788@nixpkgs.nixlore.dev>
References: <552788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552788/commits/75f0cb85baf8cf79c87de1223cd786ef0bdc764f
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asserts on the runner version the binary reports, rather than on its exit
status, and takes finalAttrs.finalPackage so an override is what gets
tested.

testers.testVersion is not used here because the runner needs a writable
HOME and --allow-empty to run outside a project.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sb/sbt/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sb/sbt/package.nix b/pkgs/by-name/sb/sbt/package.nix
index 060d2d67ded1..f55ccb8e8ef6 100644
--- a/pkgs/by-name/sb/sbt/package.nix
+++ b/pkgs/by-name/sb/sbt/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   zlib,
   ncurses,
+  runCommand,
 }:
 
 let
@@ -81,6 +82,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.tests.version = runCommand "${finalAttrs.pname}-version" { } ''
+    export HOME="$TMPDIR"
+    ${lib.getExe finalAttrs.finalPackage} --version --allow-empty > version.txt
+    grep -q 'sbt runner version: ${finalAttrs.version}' version.txt
+    touch $out
+  '';
+
   meta = {
     homepage = "https://www.scala-sbt.org/";
     changelog = "https://github.com/sbt/sbt/releases/tag/v${finalAttrs.version}";
