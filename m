From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nzbhydra2: 8.9.0 -> 9.1.1
Date: Wed, 14 Oct 2026 15:04:30 +0000
Message-ID: <574030.patch.327474cf0b7d@nixpkgs.nixlore.dev>
In-Reply-To: <574030@nixpkgs.nixlore.dev>
References: <574030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574030/commits/327474cf0b7db48cfaad80ec7fb5203cafc0b4eb
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/theotherp/nzbhydra2/releases/tag/v9.1.1

The web UI is now a React app. It is built by a separate
`nzbhydra2.frontend` npm derivation (Node 26) and copied into the Maven
build. The exec plugin, which would run `npm ci`, is skipped.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/nz/nzbhydra2/package.nix | 75 +++++++++++++++++++++------
 1 file changed, 58 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
index 85abe34f4081..d8de4d5238af 100644
--- a/pkgs/by-name/nz/nzbhydra2/package.nix
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -5,14 +5,25 @@
   nixosTests,
   maven,
   fetchFromGitHub,
+  buildNpmPackage,
   jdk,
+  nodejs_26,
   nix-update-script,
   xmlstarlet,
 }:
 
-# Skip some plugins not required for NixOS packaging to reduce required dependencies.
-# Also skip the integration tests because they don't work in the sandbox.
 let
+  version = "9.1.1";
+
+  src = fetchFromGitHub {
+    owner = "theotherp";
+    repo = "nzbhydra2";
+    tag = "v${version}";
+    hash = "sha256-z1qyT6B//skWFGKysvOauZcFAJyul6ouAL2uwSANFqk=";
+  };
+
+  # Skip some plugins not required for NixOS packaging to reduce required dependencies.
+  # Also skip the integration tests because they don't work in the sandbox.
   projectFilter = "--projects ${
     lib.concatMapStringsSep "," (x: "!org.nzbhydra:${x}") [
       "github-release-plugin"
@@ -28,27 +39,49 @@ let
 
   timestampParameter = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 
+  # The UI is built by the `frontend` derivation; the exec plugin would run `npm ci`, which needs network access.
   parameters = lib.concatStringsSep " " [
     projectFilter
     timestampParameter
+    "-Dexec.skip=true"
   ];
-in
-maven.buildMavenPackage rec {
-  pname = "nzbhydra2";
-  version = "8.9.0";
 
-  src = fetchFromGitHub {
-    owner = "theotherp";
-    repo = "nzbhydra2";
-    tag = "v${version}";
-    hash = "sha256-c8rQ53YROPx+YZo/YdaKs/51ZZQpwwbSLk/bMGY0m2c=";
+  frontend = buildNpmPackage {
+    pname = "nzbhydra2-frontend";
+    inherit version src;
+
+    sourceRoot = "${src.name}/core/ui-react";
+
+    nodejs = nodejs_26;
+
+    npmDepsHash = "sha256-WwjJ6hDfl/aQWQ4yQNB+H6hD78k5iKuGB/rdqx7PQxk=";
+
+    installPhase = ''
+      runHook preInstall
+
+      cp -r dist $out
+
+      runHook postInstall
+    '';
   };
 
-  mvnHash = "sha256-MsgggsSjsy1fTW15guL4E0g7Au15WCJqmv1f/UXdSCo=";
+  copyFrontend = ''
+    mkdir -p core/target/classes/static
+    cp -r ${frontend} core/target/classes/static/react
+    chmod -R u+w core/target/classes/static/react
+  '';
+in
+maven.buildMavenPackage {
+  pname = "nzbhydra2";
+  inherit version src;
+
+  mvnHash = "sha256-J/yRwJIfonXFOMCuQAQyaDoggpAqSCQ90E0VNb8Cx0k=";
 
+  # The fetch runs core's tests too, and WebConfigurationTest needs the UI bundle on the classpath.
   mvnFetchExtraArgs.preBuild = ''
     mvn -nsu "${timestampParameter}" --projects org.nzbhydra:github-release-plugin "-Dmaven.repo.local=$out/.m2" clean install
-  '';
+  ''
+  + copyFrontend;
 
   mvnFetchExtraArgs.postInstall = ''
     ${lib.getExe xmlstarlet} ed -L -u "/metadata/versioning/lastUpdated" -v "0" $out/.m2/org/nzbhydra/github-release-plugin/maven-metadata-local.xml
@@ -65,12 +98,14 @@ maven.buildMavenPackage rec {
     makeWrapper
   ];
 
+  preBuild = copyFrontend;
+
   installPhase = ''
     runHook preInstall
 
-    install -d -m 755 "$out/lib/${pname}/lib"
-    cp -rt "$out/lib/${pname}/lib" core/target/*-exec.jar
-    touch "$out/lib/${pname}/readme.md"
+    install -d -m 755 "$out/lib/nzbhydra2/lib"
+    cp -rt "$out/lib/nzbhydra2/lib" core/target/*-exec.jar
+    touch "$out/lib/nzbhydra2/readme.md"
     install -D -m 755 "other/wrapper/nzbhydra2wrapperPy3.py" "$out/lib/nzbhydra2/nzbhydra2wrapperPy3.py"
 
     makeWrapper ${lib.getExe python3} "$out/bin/nzbhydra2" \
@@ -81,10 +116,16 @@ maven.buildMavenPackage rec {
   '';
 
   passthru = {
+    inherit frontend;
     tests = {
       inherit (nixosTests) nzbhydra2;
     };
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "frontend"
+      ];
+    };
   };
 
   meta = {
