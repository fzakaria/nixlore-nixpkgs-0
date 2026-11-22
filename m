From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gradle: run jre-generate-cacerts from buildPackages
Date: Sun, 22 Nov 2026 21:39:55 +0000
Message-ID: <591866.patch.9a64cab97d88@nixpkgs.nixlore.dev>
In-Reply-To: <591866@nixpkgs.nixlore.dev>
References: <591866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591866/commits/9a64cab97d881e572a17121eba14074c66315f01
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 151bf33b195fe8738f9735926d687804c904dab2)
---
 pkgs/development/tools/build-managers/gradle/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index 219c67545df0..8231e5c231a1 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -141,7 +141,6 @@ let
       autoPatchelfHook,
       buildPackages,
       cacert,
-      jre-generate-cacerts,
       zip,
 
       # The JDK/JRE used for running Gradle.
@@ -209,7 +208,7 @@ let
             work="$(mktemp -d)"
             pushd "$work"
             export JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE"
-            ${jre-generate-cacerts} ${buildPackages.jdk}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+            ${buildPackages.jre-generate-cacerts} ${buildPackages.jdk}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
             mkdir -p com/google/api/client/googleapis
             ${buildPackages.jdk}/bin/keytool -importkeystore -noprompt \
               -srckeystore cacerts -srcstorepass changeit \
