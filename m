From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] jre: fix missing `meta`, simplify the expression
Date: Thu, 28 Aug 2025 05:04:17 +0000
Message-ID: <437784.patch.c49861a97976@nixpkgs.nixlore.dev>
In-Reply-To: <437784@nixpkgs.nixlore.dev>
References: <437784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437784/commits/c49861a97976b8807b12b9a690557274b95a254e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 73661d9fb41c06ea7399eeb08972bf9792997b0b)
---
 pkgs/development/compilers/openjdk/jre.nix | 55 ++++++++++++----------
 1 file changed, 30 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/jre.nix b/pkgs/development/compilers/openjdk/jre.nix
index 2370774cef29..9e9498f4d6dc 100644
--- a/pkgs/development/compilers/openjdk/jre.nix
+++ b/pkgs/development/compilers/openjdk/jre.nix
@@ -7,38 +7,43 @@
   modules ? [ "java.base" ],
 }:
 
-let
-  jre = stdenv.mkDerivation {
-    pname = "${jdk.pname}-minimal-jre";
-    version = jdk.version;
+stdenv.mkDerivation (finalAttrs: {
+  pname = "${jdk.pname}-minimal-jre";
+  version = jdk.version;
 
-    nativeBuildInputs = [ jdkOnBuild ];
-    buildInputs = [ jdk ];
-    strictDeps = true;
+  nativeBuildInputs = [ jdkOnBuild ];
+  buildInputs = [ jdk ];
+  strictDeps = true;
 
-    dontUnpack = true;
+  dontUnpack = true;
 
-    # Strip more heavily than the default '-S', since if you're
-    # using this derivation you probably care about this.
-    stripDebugFlags = [ "--strip-unneeded" ];
+  # Strip more heavily than the default '-S', since if you're
+  # using this derivation you probably care about this.
+  stripDebugFlags = [ "--strip-unneeded" ];
 
-    buildPhase = ''
-      runHook preBuild
+  buildPhase = ''
+    runHook preBuild
 
-      jlink --module-path ${jdk}/lib/openjdk/jmods --add-modules ${lib.concatStringsSep "," modules} --output $out
+    jlink --module-path ${jdk}/lib/openjdk/jmods --add-modules ${lib.concatStringsSep "," modules} --output $out
 
-      runHook postBuild
-    '';
+    runHook postBuild
+  '';
 
-    dontInstall = true;
+  dontInstall = true;
 
-    passthru = {
-      home = "${jre}";
-      tests = {
-        jre_minimal-hello = callPackage ./tests/test_jre_minimal.nix { };
-        jre_minimal-hello-logging = callPackage ./tests/test_jre_minimal_with_logging.nix { };
-      };
+  passthru = {
+    home = "${finalAttrs.finalPackage}";
+    tests = {
+      jre_minimal-hello = callPackage ./tests/test_jre_minimal.nix { };
+      jre_minimal-hello-logging = callPackage ./tests/test_jre_minimal_with_logging.nix { };
     };
   };
-in
-jre
+
+  meta = jdk.meta // {
+    description = "Minimal JRE for OpenJDK ${jdk.version}";
+    longDescription = ''
+      This is a minimal JRE built from OpenJDK, containing only the specified modules.
+      It is suitable for running Java applications that do not require the full JDK.
+    '';
+  };
+})
