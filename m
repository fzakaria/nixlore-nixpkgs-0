From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graalvm-ce: generate cacerts from cacert
Date: Fri, 23 Oct 2026 01:15:06 +0000
Message-ID: <577604.patch.3961f527a223@nixpkgs.nixlore.dev>
In-Reply-To: <577604@nixpkgs.nixlore.dev>
References: <577604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577604/commits/3961f527a2230734f10ea70cc22cb8890e7f4cbc
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../community-edition/buildGraalvm.nix        | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index ce43b3d1170f..61961e4562c5 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -3,12 +3,14 @@
   stdenv,
   alsa-lib,
   autoPatchelfHook,
+  cacert,
   cairo,
   cups,
   fontconfig,
   glib,
   glibc,
   gtk3,
+  jre-generate-cacerts,
   makeWrapper,
   musl,
   runCommandCC,
@@ -33,6 +35,7 @@ let
     "stdenv"
     "alsa-lib"
     "autoPatchelfHook"
+    "cacert"
     "cairo"
     "cups"
     "darwin"
@@ -41,6 +44,7 @@ let
     "glib"
     "glibc"
     "gtk3"
+    "jre-generate-cacerts"
     "makeWrapper"
     "musl"
     "runCommandCC"
@@ -209,6 +213,23 @@ let
         done
       '';
 
+      # keytool must already be patched when postFixup regenerates cacerts
+      dontAutoPatchelf = true;
+
+      postFixup =
+        lib.optionalString stdenv.hostPlatform.isLinux ''
+          autoPatchelf -- "$out"
+        ''
+        # regenerate the CA keystore from cacert, as openjdk does; native-image copies it into its images
+        + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+          pushd "$out/lib/security"
+          rm cacerts
+          JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+            ${jre-generate-cacerts} "$out/bin/keytool" ${cacert}/etc/ssl/certs/ca-bundle.crt
+          [ -s cacerts ] || { echo "failed to generate $out/lib/security/cacerts" >&2; exit 1; }
+          popd
+        '';
+
       doInstallCheck = true;
       installCheckPhase = ''
         runHook preInstallCheck
