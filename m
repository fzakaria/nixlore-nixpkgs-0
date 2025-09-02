From: "Lucas Bergman" <lucas@bergmans.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] moneydance: refactor to allow using a custom JVM
Date: Tue, 02 Sep 2025 15:07:38 +0000
Message-ID: <439592.patch.7eacef30c2ea@nixpkgs.nixlore.dev>
In-Reply-To: <439592@nixpkgs.nixlore.dev>
References: <439592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439592/commits/7eacef30c2eabbd07487d3459eebe87e0ae6d6af
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moneydance is a Java desktop GUI program, and the world of Java GUIs is
fraught and complicated. See NixOS/nixpkgs#422043, among others. Until we
have a more unified solution across nixpkgs, this allows users to tinker
more easily.
---
 pkgs/by-name/mo/moneydance/package.nix | 34 +++++++++++++-------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
index b020ace87177..a0ae7b0c2cd7 100644
--- a/pkgs/by-name/mo/moneydance/package.nix
+++ b/pkgs/by-name/mo/moneydance/package.nix
@@ -5,14 +5,15 @@
   fetchzip,
   makeWrapper,
   openjdk23,
+  clientJdk ? openjdk23.override { enableJavaFX = true; },
   wrapGAppsHook3,
+  baseJvmFlags ? [
+    "-client"
+    "--add-modules"
+    "javafx.swing,javafx.controls,javafx.graphics"
+  ],
   jvmFlags ? [ ],
 }:
-let
-  jdk = openjdk23.override {
-    enableJavaFX = true;
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "moneydance";
   version = "2024.4_5253";
@@ -32,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
   ];
-  buildInputs = [ jdk ];
+  buildInputs = [ clientJdk ];
   dontWrapGApps = true;
 
   installPhase = ''
@@ -54,25 +55,24 @@ stdenv.mkDerivation (finalAttrs: {
   # 2. https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh
   postFixup =
     let
-      finalJvmFlags = [
-        "-client"
-        "--add-modules"
-        "javafx.swing,javafx.controls,javafx.graphics"
-        "-classpath"
-        "${placeholder "out"}/libexec/*"
-      ]
-      ++ jvmFlags
-      ++ [ "Moneydance" ];
+      finalJvmFlags =
+        baseJvmFlags
+        ++ [
+          "-classpath"
+          "${placeholder "out"}/libexec/*"
+        ]
+        ++ jvmFlags
+        ++ [ "Moneydance" ];
     in
     ''
       # This is in postFixup because gappsWrapperArgs is generated in preFixup
-      makeWrapper ${jdk}/bin/java $out/bin/moneydance \
+      makeWrapper ${clientJdk}/bin/java $out/bin/moneydance \
         "''${gappsWrapperArgs[@]}" \
         --add-flags ${lib.escapeShellArg (lib.escapeShellArgs finalJvmFlags)}
     '';
 
   passthru = {
-    inherit jdk;
+    jdk = clientJdk;
   };
 
   meta = {
