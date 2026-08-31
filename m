From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.buildEnv: enable strictDeps, enable structuredAttrs
Date: Mon, 31 Aug 2026 20:29:11 +0000
Message-ID: <558534.patch.41b6feced827@nixpkgs.nixlore.dev>
In-Reply-To: <558534@nixpkgs.nixlore.dev>
References: <558534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558534/commits/41b6feced827adcf4ce4312b18b9638da75e5ec5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildEnv already sets __structuredAttrs.
---
 .../development/interpreters/python/wrapper.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index 9ec9440bb69f..3656e129780e 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -24,9 +24,15 @@ let
   env =
     let
       paths = requiredPythonModules extraLibs ++ [
-        (runCommand "bin" { } ''
-          mkdir -p $out/bin
-        '')
+        (runCommand "bin"
+          {
+            strictDeps = true;
+            __structuredAttrs = true;
+          }
+          ''
+            mkdir -p $out/bin
+          ''
+        )
       ];
       pythonPath = "${placeholder "out"}/${python.sitePackages}";
       pythonExecutable = "${placeholder "out"}/bin/${python.executable}";
@@ -70,6 +76,8 @@ let
       ''
       + postBuild;
 
+      derivationArgs.strictDeps = true;
+
       inherit (python) meta;
 
       passthru = python.passthru // {
@@ -78,6 +86,7 @@ let
         env = stdenv.mkDerivation {
           name = "interactive-${python.name}-environment";
           nativeBuildInputs = [ env ];
+          strictDeps = true;
 
           buildCommand = ''
             echo >&2 ""
@@ -85,6 +94,8 @@ let
             echo >&2 ""
             exit 1
           '';
+
+          __structuredAttrs = true;
         };
       };
     };
