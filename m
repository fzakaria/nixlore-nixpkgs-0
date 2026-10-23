From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracecompass: generate the bundled JustJ JRE's cacerts from cacert
Date: Fri, 23 Oct 2026 01:10:10 +0000
Message-ID: <577599.patch.512e124bc8db@nixpkgs.nixlore.dev>
In-Reply-To: <577599@nixpkgs.nixlore.dev>
References: <577599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577599/commits/512e124bc8dbf0ddacb9a340682996d1e0f95edf
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/tr/tracecompass/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
index 199a5925c708..fdb6b183ea79 100644
--- a/pkgs/by-name/tr/tracecompass/package.nix
+++ b/pkgs/by-name/tr/tracecompass/package.nix
@@ -1,4 +1,5 @@
 {
+  cacert,
   coreutils,
   fetchurl,
   fontconfig,
@@ -7,6 +8,7 @@
   gsettings-desktop-schemas,
   gtk3,
   jdk21,
+  jre-generate-cacerts,
   lib,
   libx11,
   libxrender,
@@ -78,6 +80,14 @@ stdenv.mkDerivation (finalAttrs: rec {
 
     patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/trace-compass/tracecompass
 
+    # regenerate the bundled JustJ JRE's CA keystore from cacert, as openjdk does
+    (
+      cd $out/trace-compass/plugins/org.eclipse.justj.openjdk.*/jre/lib/security
+      rm cacerts
+      JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+        ${jre-generate-cacerts} ${jdk21}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+    )
+
     mkdir -p $out/bin
     makeWrapper $out/trace-compass/tracecompass $out/bin/tracecompass \
       --prefix PATH : ${lib.makeBinPath [ jdk21 ]} \
