From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zulu: generate cacerts from cacert
Date: Wed, 21 Oct 2026 22:59:07 +0000
Message-ID: <577093.patch.d47d575cc343@nixpkgs.nixlore.dev>
In-Reply-To: <577093@nixpkgs.nixlore.dev>
References: <577093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577093/commits/d47d575cc3434db057d85088a27fbfeabc17d2b6
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/development/compilers/zulu/common.nix | 28 +++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
index f7fcff839b1c..7992c266c8f8 100644
--- a/pkgs/development/compilers/zulu/common.nix
+++ b/pkgs/development/compilers/zulu/common.nix
@@ -4,6 +4,8 @@
   fetchurl,
   setJavaClassPath,
   testers,
+  cacert,
+  jre-generate-cacerts,
   enableJavaFX ? false,
   dists,
   # minimum dependencies
@@ -75,6 +77,10 @@ let
 
   isJdk8 = lib.versions.major dist.jdkVersion == "8";
 
+  # keytool regenerates cacerts at build time, so it must be runnable
+  regenerateCacerts =
+    stdenv.hostPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
   jdk = stdenv.mkDerivation rec {
     pname = "zulu-${javaPackage}";
     version = dist.jdkVersion;
@@ -121,6 +127,9 @@ let
       else
         null;
 
+    # keytool must already be patched when postFixup regenerates cacerts
+    dontAutoPatchelf = regenerateCacerts;
+
     installPhase = ''
       mkdir -p $out
       mv * $out
@@ -176,9 +185,22 @@ let
 
     # fixupPhase is moving the man to share/man which breaks it because it's a
     # relative symlink.
-    postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-      ln -nsf $bundle/Contents/Home/man $out/share/man
-    '';
+    postFixup =
+      lib.optionalString stdenv.hostPlatform.isDarwin ''
+        ln -nsf $bundle/Contents/Home/man $out/share/man
+      ''
+      # regenerate cacerts from cacert, as openjdk/generic.nix does
+      + lib.optionalString regenerateCacerts ''
+        autoPatchelf -- "$out"
+
+        pushd "$out/${lib.optionalString isJdk8 "jre/"}lib/security"
+        rm cacerts
+        JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+          ${jre-generate-cacerts} "$out/bin/keytool" ${cacert}/etc/ssl/certs/ca-bundle.crt
+        # jre-generate-cacerts ignores keytool failures
+        [ -s cacerts ] || { echo "failed to generate cacerts" >&2; exit 1; }
+        popd
+      '';
 
     passthru =
       (lib.optionalAttrs isJdk8 {
