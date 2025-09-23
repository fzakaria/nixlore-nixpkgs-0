From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openapi-generator-cli: build from source
Date: Tue, 23 Sep 2025 00:52:09 +0000
Message-ID: <445369.patch.26016750ee01@nixpkgs.nixlore.dev>
In-Reply-To: <445369@nixpkgs.nixlore.dev>
References: <445369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445369/commits/26016750ee01fc6dbc5ba3ffded0e284719478ba
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openapi-generator-cli/package.nix      | 62 +++++++++++--------
 1 file changed, 36 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index 87968f9980ef..96847c6e2f72 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -1,55 +1,65 @@
 {
   callPackage,
   lib,
-  stdenv,
-  fetchurl,
   jre_headless,
+  fetchFromGitHub,
+  maven,
   makeWrapper,
 }:
 
 let
   jre = jre_headless;
-  this = stdenv.mkDerivation (finalAttrs: {
-    version = "7.15.0";
+  version = "7.15.0";
+  mainProgram = "openapi-generator-cli";
+  this = maven.buildMavenPackage {
+    inherit version;
+
     pname = "openapi-generator-cli";
 
-    jarfilename = "openapi-generator-cli-${finalAttrs.version}.jar";
+    src = fetchFromGitHub {
+      owner = "OpenAPITools";
+      repo = "openapi-generator";
+      tag = "v${version}";
+      hash = "sha256-IgjlMOHMASijIt5nMqOZcUpxecbWljHh9rA1YUwUmwM=";
+    };
+
+    mvnHash = "sha256-woHPf7vPja70cNj6Glqr0OGAR8CV8qWiRu0hkmCcCrA=";
+    mvnParameters = "-Duser.home=$TMPDIR";
+    doCheck = false;
+
+    # Otherwise, Gradle fails with `java.net.SocketException: Operation not permitted`
+    __darwinAllowLocalNetworking = true;
 
     nativeBuildInputs = [
       makeWrapper
     ];
 
-    src = fetchurl {
-      url = "mirror://maven/org/openapitools/openapi-generator-cli/${finalAttrs.version}/${finalAttrs.jarfilename}";
-      sha256 = "sha256-TaGnzbeMOkOx6rBkiJETXow1R9Lu26Ddadrzd/hl82Y=";
-    };
-
-    dontUnpack = true;
-
     installPhase = ''
       runHook preInstall
 
-      install -D "$src" "$out/share/java/${finalAttrs.jarfilename}"
+      mkdir -p $out/bin $out/share/java
+      jarfilename=$out/share/java/openapi-generator-cli.jar
+      install -Dm644 modules/openapi-generator-cli/target/openapi-generator-cli.jar $jarfilename
 
-      makeWrapper ${jre}/bin/java $out/bin/${finalAttrs.pname} \
-        --add-flags "-jar $out/share/java/${finalAttrs.jarfilename}"
+      makeWrapper ${jre}/bin/java $out/bin/${mainProgram} \
+        --add-flags "-jar $jarfilename"
 
       runHook postInstall
     '';
 
-    meta = with lib; {
-      description = "Allows generation of API client libraries (SDK generation), server stubs and documentation automatically given an OpenAPI Spec";
-      homepage = "https://github.com/OpenAPITools/openapi-generator";
-      changelog = "https://github.com/OpenAPITools/openapi-generator/releases/tag/v${finalAttrs.version}";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.asl20;
-      maintainers = with maintainers; [ shou ];
-      mainProgram = "openapi-generator-cli";
-    };
-
     passthru.tests.example = callPackage ./example.nix {
       openapi-generator-cli = this;
     };
-  });
+
+    meta = {
+      description = "Allows generation of API client libraries (SDK generation), server stubs and documentation automatically given an OpenAPI Spec";
+      homepage = "https://github.com/OpenAPITools/openapi-generator";
+      changelog = "https://github.com/OpenAPITools/openapi-generator/releases/tag/v${version}";
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.asl20;
+      maintainers = with lib.maintainers; [ shou ];
+      inherit mainProgram;
+    };
+  };
 in
 this
