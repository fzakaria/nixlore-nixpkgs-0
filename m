From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] bats: use writeText instead of passAsFile
Date: Mon, 09 Mar 2026 15:28:12 +0000
Message-ID: <498267.patch.d3d6e2f38b51@nixpkgs.nixlore.dev>
In-Reply-To: <498267@nixpkgs.nixlore.dev>
References: <498267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498267/commits/d3d6e2f38b510bc41e98bf386e34429af6accd2a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes compatibility with __structuredAttrs.
---
 pkgs/by-name/ba/bats/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
index 0a6232cde99c..543c19248b98 100644
--- a/pkgs/by-name/ba/bats/package.nix
+++ b/pkgs/by-name/ba/bats/package.nix
@@ -18,6 +18,7 @@
   symlinkJoin,
   makeWrapper,
   runCommand,
+  writeText,
   doInstallCheck ? true,
   # packages that use bats (for update testing)
   bash-preexec,
@@ -157,7 +158,7 @@ resholve.mkDerivation rec {
     libraries =
       runCommand "${bats.name}-with-libraries-test"
         {
-          testScript = ''
+          testScript = writeText "bats-libraries-test-script" ''
             setup() {
               bats_load_library bats-support
               bats_load_library bats-assert
@@ -191,7 +192,6 @@ resholve.mkDerivation rec {
               assert_output "hi"
             }
           '';
-          passAsFile = [ "testScript" ];
         }
         ''
           ${
@@ -201,7 +201,7 @@ resholve.mkDerivation rec {
               p.bats-file
               p.bats-detik
             ])
-          }/bin/bats "$testScriptPath"
+          }/bin/bats "$testScript"
           touch "$out"
         '';
 
