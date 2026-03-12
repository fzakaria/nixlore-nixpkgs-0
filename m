From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swagger-codegen: use maven.buildMavenPackage
Date: Thu, 12 Mar 2026 20:53:52 +0000
Message-ID: <499370.patch.b4180129e9a0@nixpkgs.nixlore.dev>
In-Reply-To: <499370@nixpkgs.nixlore.dev>
References: <499370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499370/commits/b4180129e9a0d4034061d0c900199edda4719f48
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swagger-codegen/package.nix | 50 ++++++++++++++-------
 1 file changed, 35 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sw/swagger-codegen/package.nix b/pkgs/by-name/sw/swagger-codegen/package.nix
index ee80872c3a69..2a02e8512b75 100644
--- a/pkgs/by-name/sw/swagger-codegen/package.nix
+++ b/pkgs/by-name/sw/swagger-codegen/package.nix
@@ -1,39 +1,59 @@
 {
   lib,
-  stdenv,
-  fetchurl,
+  maven,
+  fetchFromGitHub,
   jre,
   makeWrapper,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
-  version = "2.4.52";
+maven.buildMavenPackage rec {
   pname = "swagger-codegen";
+  version = "2.4.52";
+
+  src = fetchFromGitHub {
+    owner = "swagger-api";
+    repo = "swagger-codegen";
+    tag = "v${version}";
+    hash = "sha256-IClfRF2U4HhtAKoeeg+J7hwnNMF2aRY6BCKM2qg3m9w=";
+  };
+
+  mvnHash = "sha256-zuYMCX5OfRQ2o1KfEiKx87d0re+94tN6wI6VOTQna88=";
 
-  jarfilename = "${pname}-cli-${version}.jar";
+  mvnParameters = toString [
+    "-pl modules/swagger-codegen-cli"
+    "-am"
+    "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z"
+  ];
 
   nativeBuildInputs = [
     makeWrapper
   ];
 
-  src = fetchurl {
-    url = "mirror://maven/io/swagger/${pname}-cli/${version}/${jarfilename}";
-    sha256 = "sha256-8MwqDGP6A2V2B0kGOTVpf66yOGzUCe1bFOO/l+GBrmY=";
-  };
+  installPhase = ''
+    runHook preInstall
 
-  dontUnpack = true;
+    mkdir -p $out/bin $out/share/java
+    install -Dm644 modules/swagger-codegen-cli/target/swagger-codegen-cli.jar $out/share/java
 
-  installPhase = ''
-    install -D $src $out/share/java/${jarfilename}
+    makeWrapper ${jre}/bin/java $out/bin/swagger-codegen \
+      --add-flags "-jar $out/share/java/swagger-codegen-cli.jar"
 
-    makeWrapper ${jre}/bin/java $out/bin/${pname} \
-      --add-flags "-jar $out/share/java/${jarfilename}"
+    runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
   meta = {
     description = "Allows generation of API client libraries (SDK generation), server stubs and documentation automatically given an OpenAPI Spec";
     homepage = "https://github.com/swagger-api/swagger-codegen";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    changelog = "https://github.com/swagger-api/swagger-codegen/releases/tag/v${version}";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.jraygauthier ];
     mainProgram = "swagger-codegen";
