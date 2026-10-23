From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corretto: generate cacerts from cacert
Date: Fri, 23 Oct 2026 01:02:23 +0000
Message-ID: <577594.patch.e3f41e9b3cef@nixpkgs.nixlore.dev>
In-Reply-To: <577594@nixpkgs.nixlore.dev>
References: <577594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577594/commits/e3f41e9b3cefd787780fa744e09ebeff8622c153
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../compilers/corretto/mk-corretto.nix        | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index 27205e5c3155..cb4e3aed4c5a 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -8,6 +8,8 @@
   fetchurl,
   stdenv,
   gradle,
+  cacert,
+  jre-generate-cacerts,
   nixpkgs-openjdk-updater,
   extraConfig ? [ ],
   rsync,
@@ -123,12 +125,26 @@ jdk.overrideAttrs (
         # openjdk/generic.nix) while giving Corretto's flags precedence.
         # Note that the OpenJdK flags contain "--with-boot-jdk=..."!
         substituteInPlace build.gradle --replace-fail "correttoCommonFlags = [" "correttoCommonFlags = [${jdk_configure_flags} ,"
-        # Finally, *append* nix-corretto-version specific flags.
-        gradleFlagsArray+=(-Pcorretto.extra_config="${extra_config}")
+        # Finally, *append* our flags. build.gradle places corretto.extra_config
+        # after Corretto's own flags, so our --with-cacerts-file (see preBuild)
+        # overrides Corretto's, and the nix-corretto-version specific flags in
+        # extra_config come last and can override ours.
+        gradleFlagsArray+=(-Pcorretto.extra_config="--with-cacerts-file=$NIX_BUILD_TOP/cacerts-gen/cacerts ${extra_config}")
       '';
 
     # since we dontConfigure, we must run this manually
-    preBuild = "gradleConfigureHook";
+    # dontConfigure also skips OpenJDK's preConfigure, so build
+    # lib/security/cacerts from cacert here, the same way it does.
+    preBuild = ''
+      gradleConfigureHook
+
+      mkdir "$NIX_BUILD_TOP/cacerts-gen"
+      (
+        cd "$NIX_BUILD_TOP/cacerts-gen"
+        JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+          ${jre-generate-cacerts} ${jdk.home}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+      )
+    '';
 
     # The Linux installer is placed at linux/universal/tar whereas the MacOS
     # one is at mac/tar.
