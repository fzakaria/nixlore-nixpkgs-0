From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eclipses: generate the bundled JustJ JRE's cacerts from cacert
Date: Fri, 23 Oct 2026 01:05:21 +0000
Message-ID: <577595.patch.721434361695@nixpkgs.nixlore.dev>
In-Reply-To: <577595@nixpkgs.nixlore.dev>
References: <577595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577595/commits/721434361695785e5a6090439f6d9bbfa9ee7b83
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../applications/editors/eclipse/build-eclipse.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/eclipse/build-eclipse.nix b/pkgs/applications/editors/eclipse/build-eclipse.nix
index 4a60a0396352..8e792d3ada5e 100644
--- a/pkgs/applications/editors/eclipse/build-eclipse.nix
+++ b/pkgs/applications/editors/eclipse/build-eclipse.nix
@@ -17,6 +17,8 @@
   webkitgtk_4_1,
   makeWrapper,
   perl,
+  cacert,
+  jre-generate-cacerts,
   ...
 }:
 
@@ -109,6 +111,18 @@ stdenv.mkDerivation (finalAttrs: {
 
     # ensure eclipse.ini does not try to use a justj jvm, as those aren't compatible with nix
     perl -i -p0e 's|-vm\nplugins/org.eclipse.justj.*/jre/bin.*\n||' $out/eclipse/eclipse.ini
+  ''
+  # regenerate the bundled JustJ JRE's CA keystore from cacert, as openjdk does
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for cacerts in $out/eclipse/plugins/org.eclipse.justj.openjdk.*/jre/lib/security/cacerts; do
+      [ -e "$cacerts" ] || continue
+      (
+        cd "$(dirname "$cacerts")"
+        rm cacerts
+        JAVA_TOOL_OPTIONS="-Dkeystore.pkcs12.certProtectionAlgorithm=NONE -Dkeystore.pkcs12.macAlgorithm=NONE" \
+          ${jre-generate-cacerts} ${jdk}/bin/keytool ${cacert}/etc/ssl/certs/ca-bundle.crt
+      )
+    done
   ''; # */
 
   passthru.updateScript = ./update.sh;
