From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins: Move creation of jenkins-cli wrapper to NixOS module
Date: Tue, 24 Nov 2026 00:47:00 +0000
Message-ID: <592363.patch.2e458970a4af@nixpkgs.nixlore.dev>
In-Reply-To: <592363@nixpkgs.nixlore.dev>
References: <592363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592363/commits/2e458970a4af0fc2c10b951f4ff22d4ba8349ecd
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading a whole JDK just to extract one file is not reasonable.
Also, since Jenkins supports multiple Java versions (21 and 25 at the
moment), the wrapper shouldn't enforce a specific version.

Thus, move the creation of the wrapper script to the respective NixOS
module, which allows configuring a custom package for Jenkins and Java.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../continuous-integration/jenkins/default.nix   |  6 +++++-
 pkgs/by-name/je/jenkins/package.nix              | 16 ++++++----------
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 97f1f037546d..9c7ab71f801b 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -7,6 +7,10 @@
 let
   cfg = config.services.jenkins;
   jenkinsUrl = "http://${cfg.listenAddress}:${toString cfg.port}${cfg.prefix}";
+
+  scriptJenkinsCli = pkgs.writeShellScriptBin "jenkins-cli" ''
+    ${cfg.javaPackage}/bin/java -jar ${cfg.package}/share/jenkins-cli.jar "$@"
+  '';
 in
 {
   options = {
@@ -170,7 +174,7 @@ in
       systemPackages = [
         pkgs.dejavu_fonts
       ]
-      ++ lib.optional cfg.withCLI cfg.package;
+      ++ lib.optional cfg.withCLI scriptJenkinsCli;
 
       variables =
         { }
diff --git a/pkgs/by-name/je/jenkins/package.nix b/pkgs/by-name/je/jenkins/package.nix
index f4975210c591..24815274a8bb 100644
--- a/pkgs/by-name/je/jenkins/package.nix
+++ b/pkgs/by-name/je/jenkins/package.nix
@@ -6,14 +6,13 @@
   coreutils,
   git,
   gnused,
-  makeWrapper,
   nix,
-  jdk25,
   writeScript,
   nixosTests,
   jq,
   cacert,
   curl,
+  unzip,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -28,19 +27,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-2YAy0kAcVAo1YTqC7TWJIfzzFm1ebqqvYKeUGEW+MlE=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ unzip ];
 
   buildCommand = ''
-    mkdir -p "$out/bin" "$out/share" "$out/webapps"
+    mkdir -p "$out/share" "$out/webapps"
 
     cp "$src" "$out/webapps/jenkins.war"
 
-    # Create the `jenkins-cli` command.
-    ${jdk25}/bin/jar -xf "$src" WEB-INF/lib/cli-${finalAttrs.version}.jar \
-      && mv WEB-INF/lib/cli-${finalAttrs.version}.jar "$out/share/jenkins-cli.jar"
-
-    makeWrapper "${jdk25}/bin/java" "$out/bin/jenkins-cli" \
-      --add-flags "-jar $out/share/jenkins-cli.jar"
+    # Extract jenkins-cli tool
+    unzip -j "$src" "WEB-INF/lib/cli-${finalAttrs.version}.jar" -d "$out/share"
+    mv "$out/share/cli-${finalAttrs.version}.jar" "$out/share/jenkins-cli.jar"
   '';
 
   passthru = {
