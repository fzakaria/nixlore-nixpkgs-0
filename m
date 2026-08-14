From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] metals: stop leaking deps and extraJavaOpts into the build
Date: Fri, 14 Aug 2026 21:07:58 +0000
Message-ID: <552786.patch.d9266c2b3cdb@nixpkgs.nixlore.dev>
In-Reply-To: <552786@nixpkgs.nixlore.dev>
References: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786/commits/d9266c2b3cdbe7660b8f65b786aa05298bf37526
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both were top-level mkDerivation attributes, so they reached the builder
as environment variables. extraJavaOpts becomes a package argument, the
way josm takes its own, and deps moves under passthru, which is also what
makes it reachable for an updater the way dotnet fetch-deps and
fetchedMavenDeps are.

Both keep their names and defaults, so the build is unchanged and the
flags stay tunable -- through
`metals.override { extraJavaOpts = "-Xmx4g"; }` now rather than
.overrideAttrs.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/me/metals/package.nix | 35 +++++++++++++++---------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index 6e56a47d2bb8..6a0821616f11 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -5,45 +5,44 @@
   jre,
   makeWrapper,
   setJavaClassPath,
+  extraJavaOpts ? "-XX:+UseG1GC -XX:+UseStringDeduplication -Xss4m -Xms100m",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "metals";
   version = "1.6.8";
 
-  deps = stdenv.mkDerivation {
-    name = "metals-deps-${finalAttrs.version}";
-    buildCommand = ''
-      export COURSIER_CACHE=$(pwd)
-      ${coursier}/bin/cs fetch org.scalameta:metals_2.13:${finalAttrs.version} org.scalameta:metals-mcp_2.13:${finalAttrs.version} > deps
-      mkdir -p $out/share/java
-      cp $(< deps) $out/share/java/
-    '';
-    outputHashMode = "recursive";
-    outputHashAlgo = "sha256";
-    outputHash = "sha256-LdZ6I7zOUTHgS/TTo0T6Dh+Kb3YpgJg8gK0UngsA7Gs=";
-  };
-
   nativeBuildInputs = [
     makeWrapper
     setJavaClassPath
   ];
-  buildInputs = [ finalAttrs.deps ];
+  buildInputs = [ finalAttrs.passthru.deps ];
 
   dontUnpack = true;
 
-  extraJavaOpts = "-XX:+UseG1GC -XX:+UseStringDeduplication -Xss4m -Xms100m";
-
   installPhase = ''
     mkdir -p $out/bin
 
     makeWrapper ${jre}/bin/java $out/bin/metals \
-      --add-flags "${finalAttrs.extraJavaOpts} -cp $CLASSPATH scala.meta.metals.Main"
+      --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.Main"
 
     makeWrapper ${jre}/bin/java $out/bin/metals-mcp \
-      --add-flags "${finalAttrs.extraJavaOpts} -cp $CLASSPATH scala.meta.metals.McpMain"
+      --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.McpMain"
   '';
 
+  passthru.deps = stdenv.mkDerivation {
+    name = "metals-deps-${finalAttrs.version}";
+    buildCommand = ''
+      export COURSIER_CACHE=$(pwd)
+      ${coursier}/bin/cs fetch org.scalameta:metals_2.13:${finalAttrs.version} org.scalameta:metals-mcp_2.13:${finalAttrs.version} > deps
+      mkdir -p $out/share/java
+      cp $(< deps) $out/share/java/
+    '';
+    outputHashMode = "recursive";
+    outputHashAlgo = "sha256";
+    outputHash = "sha256-LdZ6I7zOUTHgS/TTo0T6Dh+Kb3YpgJg8gK0UngsA7Gs=";
+  };
+
   meta = {
     homepage = "https://scalameta.org/metals/";
     license = lib.licenses.asl20;
