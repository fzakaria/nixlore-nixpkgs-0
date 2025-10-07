From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fetchedMavenDeps: honor NIX_SSL_CERT_FILE
Date: Tue, 07 Oct 2025 15:27:23 +0000
Message-ID: <449542.patch.36a6eeecf1bd@nixpkgs.nixlore.dev>
In-Reply-To: <449542@nixpkgs.nixlore.dev>
References: <449542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449542/commits/36a6eeecf1bdaf0a6cbbf67404aba5886b21f9bc
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Java doesn't honor NIX_SSL_CERT_FILE out of the box, but instead uses
its own concept of a key store.

If we see the environment variable being set, we can create a new key
store with all certs in that file and pass it to the JVM.

(cherry picked from commit cd931bff240f5dd9425ab5680bca4357f329820d)
---
 pkgs/by-name/ma/maven/build-maven-package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index 644c50020264..4ed6380752fd 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -57,6 +57,14 @@ let
           ${writeProxySettings} $mvnSettingsFile
           MAVEN_EXTRA_ARGS="-s=$mvnSettingsFile"
         fi
+
+        # handle cacert by populating a trust store on the fly
+        if [[ -n "''${NIX_SSL_CERT_FILE-}" ]] && [[ "''${NIX_SSL_CERT_FILE-}" != "/no-cert-file.crt" ]];then
+          keyStoreFile="$(mktemp -d)/keystore"
+          keyStorePwd="$(head -c10 /dev/random | base32)"
+          echo y | ${jdk}/bin/keytool -importcert -file "$NIX_SSL_CERT_FILE" -alias alias -keystore "$keyStoreFile" -storepass "$keyStorePwd"
+          MAVEN_EXTRA_ARGS="$MAVEN_EXTRA_ARGS -Djavax.net.ssl.trustStore=$keyStoreFile -Djavax.net.ssl.trustStorePassword=$keyStorePwd"
+        fi
       ''
       + lib.optionalString buildOffline ''
         mvn $MAVEN_EXTRA_ARGS de.qaware.maven:go-offline-maven-plugin:1.2.8:resolve-dependencies -Dmaven.repo.local=$out/.m2 ${mvnDepsParameters}
