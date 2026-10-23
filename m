From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlaplus-toolbox: generate the bundled JRE's cacerts from cacert
Date: Fri, 23 Oct 2026 01:10:46 +0000
Message-ID: <577600.patch.e3b7063ba364@nixpkgs.nixlore.dev>
In-Reply-To: <577600@nixpkgs.nixlore.dev>
References: <577600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577600/commits/e3b7063ba3640dd800b122295f7a776d8182c80a
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/tl/tlaplus-toolbox/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/tl/tlaplus-toolbox/package.nix b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
index a4d098c3a3ac..b8c8ae8ebe2c 100644
--- a/pkgs/by-name/tl/tlaplus-toolbox/package.nix
+++ b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
@@ -12,6 +12,9 @@
   copyDesktopItems,
   bintools,
   unzip,
+  cacert,
+  jdk_headless,
+  jre-generate-cacerts,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -60,6 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf --set-interpreter ${bintools.dynamicLinker} \
       "$(find "$out/libexec/toolbox" -name jspawnhelper)"
 
+    # regenerate the bundled JRE's CA keystore from cacert, as openjdk does
+    pushd "$out"/libexec/toolbox/plugins/org.lamport.openjdk.*/jre/lib/security
+    rm cacerts
+    JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+      ${jre-generate-cacerts} ${jdk_headless}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+    popd
+
     # Populate gappsWrapperArgs now instead of in a preFixupPhase.
     gappsWrapperArgsHook
 
