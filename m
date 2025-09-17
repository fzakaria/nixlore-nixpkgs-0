From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swagger-codegen3: 3.0.62 -> 3.0.75
Date: Wed, 17 Sep 2025 12:28:45 +0000
Message-ID: <443722.patch.de84ea195d5c@nixpkgs.nixlore.dev>
In-Reply-To: <443722@nixpkgs.nixlore.dev>
References: <443722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443722/commits/de84ea195d5c91d6dc43df118c1c4cd678323582
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swagger-codegen3/package.nix | 28 ++++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sw/swagger-codegen3/package.nix b/pkgs/by-name/sw/swagger-codegen3/package.nix
index ff946a588eae..985048319d48 100644
--- a/pkgs/by-name/sw/swagger-codegen3/package.nix
+++ b/pkgs/by-name/sw/swagger-codegen3/package.nix
@@ -8,28 +8,28 @@
   swagger-codegen3,
 }:
 
-stdenv.mkDerivation rec {
-  version = "3.0.62";
+stdenv.mkDerivation (finalAttrs: {
   pname = "swagger-codegen";
-
-  jarfilename = "${pname}-cli-${version}.jar";
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
+  version = "3.0.75";
 
   src = fetchurl {
-    url = "mirror://maven/io/swagger/codegen/v3/${pname}-cli/${version}/${jarfilename}";
-    sha256 = "sha256-23opx14BRfG7SjcSKXu59wmrrJsJiGebiMRvidV2gE8=";
+    url = "mirror://maven/io/swagger/codegen/v3/swagger-codegen-cli/${finalAttrs.version}/swagger-codegen-cli-${finalAttrs.version}.jar";
+    hash = "sha256-Na6aWKq1SU/zWfxRf4ZH73lJy/dwbzz7coXP61zFv+E=";
   };
 
   dontUnpack = true;
 
+  nativeBuildInputs = [ makeWrapper ];
+
   installPhase = ''
-    install -D $src $out/share/java/${jarfilename}
+    runHook preInstall
+
+    install -D $src $out/share/java/swagger-codegen-cli-${finalAttrs.version}.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/swagger-codegen3 \
+      --add-flags "-jar $out/share/java/swagger-codegen-cli-${finalAttrs.version}.jar"
 
-    makeWrapper ${jre}/bin/java $out/bin/${pname}3 \
-      --add-flags "-jar $out/share/java/${jarfilename}"
+    runHook postInstall
   '';
 
   passthru.tests.version = testers.testVersion {
@@ -46,4 +46,4 @@ stdenv.mkDerivation rec {
     mainProgram = "swagger-codegen3";
     platforms = lib.platforms.all;
   };
-}
+})
