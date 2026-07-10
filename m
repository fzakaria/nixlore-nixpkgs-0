From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bundlerApp: use stdenvNoCC.mkDerivation + buildCommand
Date: Fri, 10 Jul 2026 07:45:41 +0000
Message-ID: <540237.patch.71b9cdf99076@nixpkgs.nixlore.dev>
In-Reply-To: <540237@nixpkgs.nixlore.dev>
References: <540237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540237/commits/71b9cdf990766666b23a0d036f2328fafb1b8b41
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/bundler-app/default.nix            | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
index b4cde70bdce2..78e5eccd8005 100644
--- a/pkgs/development/ruby-modules/bundler-app/default.nix
+++ b/pkgs/development/ruby-modules/bundler-app/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
+  stdenvNoCC,
   callPackage,
-  runCommand,
   makeWrapper,
   ruby,
 }@defs:
@@ -77,7 +77,12 @@ let
         // passthru;
     };
 in
-runCommand basicEnv.name cmdArgs ''
+stdenvNoCC.mkDerivation (
+  finalAttrs:
+  cmdArgs
+  // {
+    inherit (basicEnv) name;
+    buildCommand = ''
   mkdir -p $out/bin
   ${(lib.concatMapStrings (x: "ln -s '${basicEnv}/bin/${x}' $out/bin/${x};\n") exes)}
   ${
@@ -105,4 +110,6 @@ runCommand basicEnv.name cmdArgs ''
     done
     compressManPages "''${!outputMan}"
   ''}
-''
+    '';
+  }
+)
