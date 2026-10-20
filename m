From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gradle: run jre-generate-cacerts from buildPackages
Date: Tue, 20 Oct 2026 22:27:56 +0000
Message-ID: <576575.patch.151bf33b195f@nixpkgs.nixlore.dev>
In-Reply-To: <576575@nixpkgs.nixlore.dev>
References: <576575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576575/commits/151bf33b195fe8738f9735926d687804c904dab2
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/gradle/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index b80f5f327133..4125ca6c87fe 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -153,7 +153,6 @@ let
       autoPatchelfHook,
       buildPackages,
       cacert,
-      jre-generate-cacerts,
       zip,
 
       # The JDK/JRE used for running Gradle.
@@ -221,7 +220,7 @@ let
             work="$(mktemp -d)"
             pushd "$work"
             export JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE"
-            ${jre-generate-cacerts} ${buildPackages.jdk}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+            ${buildPackages.jre-generate-cacerts} ${buildPackages.jdk}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
             mkdir -p com/google/api/client/googleapis
             ${buildPackages.jdk}/bin/keytool -importkeystore -noprompt \
               -srckeystore cacerts -srcstorepass changeit \
