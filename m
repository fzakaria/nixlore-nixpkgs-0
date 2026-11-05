From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetty: migrate to buildMavenPackage
Date: Thu, 05 Nov 2026 15:15:10 +0000
Message-ID: <583656.patch.f3affa7b1f2c@nixpkgs.nixlore.dev>
In-Reply-To: <583656@nixpkgs.nixlore.dev>
References: <583656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583656/commits/f3affa7b1f2c367153cdcd0db9db209fba445d13
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetty/default.nix | 78 +++++++++++++++++++++++--------
 1 file changed, 59 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/je/jetty/default.nix b/pkgs/by-name/je/jetty/default.nix
index af09fbe20181..cee0ab8f2c9a 100644
--- a/pkgs/by-name/je/jetty/default.nix
+++ b/pkgs/by-name/je/jetty/default.nix
@@ -1,46 +1,85 @@
 {
   lib,
-  stdenvNoCC,
-  fetchurl,
-  gitUpdater,
+  maven,
+  fetchFromGitHub,
+  jdk17_headless,
+  nix-update-script,
 }:
 
 let
   generic =
-    { version, hash }:
-    stdenvNoCC.mkDerivation rec {
+    {
+      version,
+      hash,
+      mvnHash,
+    }:
+    maven.buildMavenPackage {
       pname = "jetty";
 
-      inherit version;
+      inherit version mvnHash;
 
-      src = fetchurl {
-        url = "mirror://maven/org/eclipse/jetty/jetty-home/${version}/jetty-home-${version}.tar.gz";
+      src = fetchFromGitHub {
+        owner = "jetty";
+        repo = "jetty.project";
+        tag = "jetty-${version}";
         inherit hash;
       };
 
-      dontBuild = true;
+      mvnJdk = jdk17_headless;
+
+      postPatch = ''
+        # remove the mimir caching extension
+        rm .mvn/extensions.xml
+      '';
+
+      mvnParameters = lib.escapeShellArgs [
+        # skip checkstyle, enforcer, spotbugs, spotless and tests
+        "-Pfast"
+        # only build jetty-home and the modules it depends on
+        "--projects=jetty-home"
+        "--also-make"
+        # requires a git checkout
+        "-Dmaven.buildNumber.skip=true"
+        # njord writes to user.home, which is not writable on darwin
+        "-Dnjord.enabled=false"
+        # the build cache is not reproducible
+        "-Dmaven.build.cache.enabled=false"
+        # make the build timestamp deterministic
+        "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z"
+      ];
+
+      # The upstream test suite is very large, needs network access and
+      # containers, and would also run in the fetchedMavenDeps derivation.
+      doCheck = false;
 
       installPhase = ''
+        runHook preInstall
+
         mkdir -p $out
-        mv etc lib modules start.jar $out
+        cp -r jetty-home/target/jetty-home/{etc,lib,modules,start.jar} $out
+
+        runHook postInstall
       '';
 
-      passthru.updateScript = gitUpdater {
-        url = "https://github.com/jetty/jetty.project.git";
-        allowedVersions = "^${lib.versions.major version}\\.";
-        ignoredVersions = "(alpha|beta).*";
-        rev-prefix = "jetty-";
+      passthru.updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "^jetty-(${lib.versions.major version}\\.[0-9.]+)$"
+        ];
       };
 
       meta = {
         changelog = "https://github.com/jetty/jetty.project/releases/tag/jetty-${version}";
-        description = "Web server and javax.servlet container";
+        description = "Web server and servlet container";
         homepage = "https://jetty.org/";
         platforms = lib.platforms.all;
-        sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+        sourceProvenance = with lib.sourceTypes; [
+          fromSource
+          binaryBytecode
+        ];
         license = with lib.licenses; [
           asl20
-          epl10
+          epl20
         ];
         maintainers = with lib.maintainers; [
           emmanuelrosa
@@ -53,6 +92,7 @@ in
 {
   jetty_12 = generic {
     version = "12.1.14";
-    hash = "sha256-8mm3uYaRpIZH5UylvOnRBCwOtfEqCIeHmXT0GPcLqiM=";
+    hash = "sha256-fI52BAW1ZEtsEF6ByLmvtmFkAq+xvo1Eq4q+pHPuSG0=";
+    mvnHash = "sha256-2MsV50zA3nluSrq93hZulC7r3oCDdwnZbEXWvmeCl18=";
   };
 }
