From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk: generate cacerts from cacert for JDK 11+
Date: Wed, 21 Oct 2026 10:34:21 +0000
Message-ID: <576772.patch.2e82a849fff9@nixpkgs.nixlore.dev>
In-Reply-To: <576772@nixpkgs.nixlore.dev>
References: <576772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576772/commits/2e82a849fff94e27594e03c975985f9010ebc8b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JDK 8 already builds its cacerts from cacert. JDK 11 and later shipped
the CA list that comes with the OpenJDK source. That list does not get
the cacert updates, for example the removal of distrusted roots.

Generate the keystore with the bootstrap keytool before configure and
give it to --with-cacerts-file. The file goes into the java.base jmod,
so jlink images such as jre_minimal also use it.

Write a PKCS12 store without a password, like upstream. The JDK opens
cacerts without a password, so it cannot read certificates that a
password protects.

Assisted-by: Claude Code (claude-opus-5)
(cherry picked from commit b1e20b25b1ce70bfae35f3abda428cb226921b50)
---
 pkgs/development/compilers/openjdk/generic.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 7d123cb1fdf9..7e95df311b51 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -401,6 +401,18 @@ stdenv.mkDerivation (finalAttrs: {
     # Set number of jobs to use when building.
     ''
       configureFlags+=("--with-jobs=''${NIX_BUILD_CORES}")
+    ''
+    # Build lib/security/cacerts from cacert instead of the bundled CA list.
+    # It goes into the java.base jmod, so jlink images also get it.
+    # Like upstream, write a PKCS12 store without a password: the JDK opens
+    # cacerts without one, and cannot read password-protected certificates.
+    + lib.optionalString atLeast11 ''
+      mkdir "$NIX_BUILD_TOP/cacerts-gen"
+      pushd "$NIX_BUILD_TOP/cacerts-gen"
+      JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+        ${jre-generate-cacerts} ${jdk-bootstrap'.home}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+      popd
+      configureFlags+=("--with-cacerts-file=$NIX_BUILD_TOP/cacerts-gen/cacerts")
     '';
 
   env = {
