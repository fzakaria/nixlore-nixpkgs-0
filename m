From: "Allsimon" <simon.allegraud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven.buildMavenPackage: use maven's jdk by default
Date: Fri, 23 Oct 2026 19:35:15 +0000
Message-ID: <578013.patch.fbefc9094588@nixpkgs.nixlore.dev>
In-Reply-To: <578013@nixpkgs.nixlore.dev>
References: <578013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578013/commits/fbefc909458807ef5931aae85c38d10ce3306cdf
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builder defaulted mvnJdk to the global jdk and always ran keytool
from it, so overriding maven's jdk (or using maven_4) still pulled in
and built with jdk21. Expose the JDK that mvn is wrapped with as
maven.jdk, and use it both as the default mvnJdk and for keytool.
---
 pkgs/by-name/ma/maven/build-maven-package.nix | 4 ++--
 pkgs/by-name/ma/maven/package.nix             | 2 ++
 pkgs/by-name/ma/maven_4/package.nix           | 2 ++
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index 98e88f1f642b..95f825f2acd9 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -18,7 +18,7 @@ let
       postPatch ? null,
       pname,
       version,
-      mvnJdk ? jdk,
+      mvnJdk ? maven.jdk or jdk,
       mvnHash ? "",
       /**
         Maven goal to execute. Normally the the default should be used, but some special cases need other goals.
@@ -83,7 +83,7 @@ let
             # handle cacert by populating a trust store on the fly
             if [[ -n "''${NIX_SSL_CERT_FILE-}" ]] && [[ "''${NIX_SSL_CERT_FILE-}" != "/no-cert-file.crt" ]];then
               echo "using ''${NIX_SSL_CERT_FILE-} as trust store"
-              ${jre-generate-cacerts} ${lib.getBin jdk}/bin/keytool $NIX_SSL_CERT_FILE
+              ${jre-generate-cacerts} ${lib.getBin mvnJdk}/bin/keytool $NIX_SSL_CERT_FILE
 
               MAVEN_EXTRA_ARGS="$MAVEN_EXTRA_ARGS -Djavax.net.ssl.trustStore=cacerts -Djavax.net.ssl.trustStorePassword=changeit"
             fi
diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
index e8b3d3f9c7ad..63cea065bf8f 100644
--- a/pkgs/by-name/ma/maven/package.nix
+++ b/pkgs/by-name/ma/maven/package.nix
@@ -59,6 +59,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         );
     in
     {
+      jdk = jdk_headless;
+
       buildMaven = callPackage ./build-maven.nix {
         maven = finalAttrs.finalPackage;
       };
diff --git a/pkgs/by-name/ma/maven_4/package.nix b/pkgs/by-name/ma/maven_4/package.nix
index 71c8d9a23b23..65bffa442a08 100644
--- a/pkgs/by-name/ma/maven_4/package.nix
+++ b/pkgs/by-name/ma/maven_4/package.nix
@@ -42,6 +42,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    jdk = jdk_headless;
+
     # Reuse maven's builder so build-maven-package.nix is not duplicated.
     buildMavenPackage = maven.mkBuildMavenPackage finalAttrs.finalPackage;
 
