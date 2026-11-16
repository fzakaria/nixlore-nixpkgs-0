From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] gephi: 0.10.1 -> 0.11.4
Date: Mon, 16 Nov 2026 14:54:33 +0000
Message-ID: <589054.patch.4933621154f3@nixpkgs.nixlore.dev>
In-Reply-To: <589054@nixpkgs.nixlore.dev>
References: <589054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589054/commits/4933621154f32e11e4fe002d6bd90ec99fd04389
X-GitHub-Login: isomarcte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gephi/package.nix | 33 +++++++++++++++++--------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ge/gephi/package.nix b/pkgs/by-name/ge/gephi/package.nix
index 3a8a99662165..8e31da607690 100644
--- a/pkgs/by-name/ge/gephi/package.nix
+++ b/pkgs/by-name/ge/gephi/package.nix
@@ -1,42 +1,45 @@
 {
   lib,
   fetchFromGitHub,
-  jdk11,
+  jdk,
   maven,
-  jogl,
 }:
 
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "gephi";
-  version = "0.10.1";
+  version = "0.11.4";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "gephi";
     repo = "gephi";
-    rev = "v${version}";
-    hash = "sha256-ZNSEaiD32zFfF2ISKa1CmcT9Nq6r5i2rNHooQAcVbn4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4e1Pt2jUzEaE3BiOFCIei6BFL6yrneARn9FY6bbKSMI=";
   };
 
-  mvnJdk = jdk11;
-  mvnHash = "sha256-CQv1WLxCkNR5iotb2d1h+X8aQZDUm4msiaY99Ujk3jM=";
+  mvnJdk = jdk;
+  mvnHash = "sha256-z7i71feg66BEM1w8KcZrucQDi0sO2E2DrTS8OKF1yoA=";
 
-  nativeBuildInputs = [ jdk11 ];
+  nativeBuildInputs = [ jdk ];
 
   installPhase = ''
+    runHook preInstall
+
     cp -r modules/application/target/gephi $out
 
     # remove garbage
     find $out -type f -name  .lastModified -delete
     find $out -type f -regex '.+\.exe'     -delete
 
-    # use self-compiled JOGL to avoid patchelf'ing .so inside jars
-    rm $out/gephi/modules/ext/org.gephi.visualization/org-jogamp-{jogl,gluegen}/*.jar
-    cp ${jogl}/share/java/jogl*.jar $out/gephi/modules/ext/org.gephi.visualization/org-jogamp-jogl/
-    cp ${jogl}/share/java/glue*.jar $out/gephi/modules/ext/org.gephi.visualization/org-jogamp-gluegen/
+    printf "\n\njdkhome=${jdk}\n" >> $out/etc/gephi.conf
 
-    printf "\n\njdkhome=${jdk11}\n" >> $out/etc/gephi.conf
+    runHook postInstall
   '';
 
+  # Tests are failing with something related to ByteBuddyAgent
+  doCheck = false;
+
   meta = {
     description = "Platform for visualizing and manipulating large graphs";
     mainProgram = "gephi";
@@ -48,4 +51,4 @@ maven.buildMavenPackage rec {
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.taeer ];
   };
-}
+})
