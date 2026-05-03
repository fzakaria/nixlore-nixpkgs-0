From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h2: use finalAttrs instead of rec
Date: Sun, 03 May 2026 10:32:39 +0000
Message-ID: <516075.patch.66807b7d5dfc@nixpkgs.nixlore.dev>
In-Reply-To: <516075@nixpkgs.nixlore.dev>
References: <516075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516075/commits/66807b7d5dfca92babd5a9799cb83bf5f789bdbd
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/h2/h2/package.nix b/pkgs/by-name/h2/h2/package.nix
index 38144b2abc98..32684fe191d6 100644
--- a/pkgs/by-name/h2/h2/package.nix
+++ b/pkgs/by-name/h2/h2/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "h2";
   version = "2.4.240";
 
@@ -19,7 +19,7 @@ maven.buildMavenPackage rec {
   src = fetchFromGitHub {
     owner = "h2database";
     repo = "h2database";
-    tag = "version-${version}";
+    tag = "version-${finalAttrs.version}";
     hash = "sha256-Cy6MoumJBhhcYT6dCHWeOfmhjGRkdNvSONdIiZaf6uU=";
   };
 
@@ -32,10 +32,10 @@ maven.buildMavenPackage rec {
 
   installPhase = ''
     mkdir -p $out/share/java
-    install -Dm644 h2/target/h2-${version}.jar $out/share/java
+    install -Dm644 h2/target/h2-${finalAttrs.version}.jar $out/share/java
 
     makeWrapper ${jre}/bin/java $out/bin/h2 \
-      --add-flags "-cp \"$out/share/java/h2-${version}.jar:\$H2DRIVERS:\$CLASSPATH\" org.h2.tools.Console"
+      --add-flags "-cp \"$out/share/java/h2-${finalAttrs.version}.jar:\$H2DRIVERS:\$CLASSPATH\" org.h2.tools.Console"
 
     mkdir -p $doc/share/doc/h2
     cp -r h2/src/docsrc/* $doc/share/doc/h2
@@ -60,4 +60,4 @@ maven.buildMavenPackage rec {
     ];
     mainProgram = "h2";
   };
-}
+})
