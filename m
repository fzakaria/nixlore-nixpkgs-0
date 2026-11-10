From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendataloader-pdf: 2.4.7 -> 2.5.20
Date: Tue, 10 Nov 2026 07:09:10 +0000
Message-ID: <585957.patch.9c880cd74b9e@nixpkgs.nixlore.dev>
In-Reply-To: <585957@nixpkgs.nixlore.dev>
References: <585957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585957/commits/9c880cd74b9e6bb27439c365955e56d56d03306c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opendataloader-pdf/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opendataloader-pdf/package.nix b/pkgs/by-name/op/opendataloader-pdf/package.nix
index 42e26580321f..9925888dc508 100644
--- a/pkgs/by-name/op/opendataloader-pdf/package.nix
+++ b/pkgs/by-name/op/opendataloader-pdf/package.nix
@@ -8,7 +8,7 @@
 
 maven.buildMavenPackage (finalAttrs: {
   pname = "opendataloader-pdf";
-  version = "2.4.7";
+  version = "2.5.20";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -17,12 +17,12 @@ maven.buildMavenPackage (finalAttrs: {
     owner = "opendataloader-project";
     repo = "opendataloader-pdf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qCU0Yb4N0KtbqVSscGLmv0xps4RwR++WxS/A44WwRlk=";
+    hash = "sha256-LMeQY+/heCP7s7u6piiWmg/K3XuytVED1Yro00PUQ/o=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/java";
 
-  mvnHash = "sha256-Rjz/c3ZDe3jZjWEdPvP132p/13MZ/ivxfY/T2k43lHE=";
+  mvnHash = "sha256-U3B8KxCna0V/WMbygd0BYoDcMTBhTHvVlDuISUwIdes=";
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 
   nativeBuildInputs = [
@@ -32,7 +32,7 @@ maven.buildMavenPackage (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 opendataloader-pdf-cli/target/opendataloader-pdf-cli-0.0.0.jar $out/share/opendataloader-pdf-cli/opendataloader-pdf-cli.jar
+    install -Dm644 opendataloader-pdf-cli/target/opendataloader-pdf-cli-${finalAttrs.version}-SNAPSHOT.jar $out/share/opendataloader-pdf-cli/opendataloader-pdf-cli.jar
 
     mkdir -p $out/bin
     makeWrapper ${lib.getExe jre} $out/bin/${finalAttrs.meta.mainProgram} \
