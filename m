From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] swagger-codegen3: use maven.buildMavenPackage
Date: Thu, 12 Mar 2026 21:18:27 +0000
Message-ID: <499376.patch.5796b27982be@nixpkgs.nixlore.dev>
In-Reply-To: <499376@nixpkgs.nixlore.dev>
References: <499376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499376/commits/5796b27982be9fe0be00468a88de6010dc477718
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swagger-codegen3/package.nix | 51 ++++++++++++--------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/sw/swagger-codegen3/package.nix b/pkgs/by-name/sw/swagger-codegen3/package.nix
index 985048319d48..0e79cff2be0d 100644
--- a/pkgs/by-name/sw/swagger-codegen3/package.nix
+++ b/pkgs/by-name/sw/swagger-codegen3/package.nix
@@ -1,49 +1,60 @@
 {
   lib,
-  stdenv,
-  fetchurl,
+  maven,
+  fetchFromGitHub,
   jre,
   makeWrapper,
-  testers,
-  swagger-codegen3,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "swagger-codegen";
-  version = "3.0.75";
+maven.buildMavenPackage rec {
+  pname = "swagger-codegen3";
+  version = "3.0.77";
 
-  src = fetchurl {
-    url = "mirror://maven/io/swagger/codegen/v3/swagger-codegen-cli/${finalAttrs.version}/swagger-codegen-cli-${finalAttrs.version}.jar";
-    hash = "sha256-Na6aWKq1SU/zWfxRf4ZH73lJy/dwbzz7coXP61zFv+E=";
+  src = fetchFromGitHub {
+    owner = "swagger-api";
+    repo = "swagger-codegen";
+    tag = "v${version}";
+    hash = "sha256-TIgn4xyFUoMk5lkYNCK9vl2Z0a46HsC5lIa2QlIBg0w=";
   };
 
-  dontUnpack = true;
+  mvnHash = "sha256-fvzmCLpN3+3D/IZOpJ5ZmraYS+79j9wFiedQmFZ6RIs=";
 
-  nativeBuildInputs = [ makeWrapper ];
+  mvnParameters = toString [
+    "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z"
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
 
   installPhase = ''
     runHook preInstall
 
-    install -D $src $out/share/java/swagger-codegen-cli-${finalAttrs.version}.jar
+    mkdir -p $out/bin $out/share/java
+    install -Dm644 modules/swagger-codegen-cli/target/swagger-codegen-cli.jar $out/share/java
 
     makeWrapper ${jre}/bin/java $out/bin/swagger-codegen3 \
-      --add-flags "-jar $out/share/java/swagger-codegen-cli-${finalAttrs.version}.jar"
+      --add-flags "-jar $out/share/java/swagger-codegen-cli.jar"
 
     runHook postInstall
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = swagger-codegen3;
-    command = "swagger-codegen3 version";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
 
   meta = {
     description = "Allows generation of API client libraries (SDK generation), server stubs and documentation automatically given an OpenAPI Spec";
     homepage = "https://github.com/swagger-api/swagger-codegen/tree/3.0.0";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    changelog = "https://github.com/swagger-api/swagger-codegen/releases/tag/v${version}";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers._1000101 ];
     mainProgram = "swagger-codegen3";
     platforms = lib.platforms.all;
   };
-})
+}
