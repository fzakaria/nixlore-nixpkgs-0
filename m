From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmd: 6.55.0 -> 7.25.0
Date: Wed, 10 Jun 2026 17:55:08 +0000
Message-ID: <530442.patch.b39589d555c9@nixpkgs.nixlore.dev>
In-Reply-To: <530442@nixpkgs.nixlore.dev>
References: <530442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530442/commits/b39589d555c929b9576dc3e0bcc11ad9f124e2ec
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmd/package.nix | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pm/pmd/package.nix b/pkgs/by-name/pm/pmd/package.nix
index d7a1be5c435a..09765cb1e806 100644
--- a/pkgs/by-name/pm/pmd/package.nix
+++ b/pkgs/by-name/pm/pmd/package.nix
@@ -4,16 +4,19 @@
   fetchurl,
   unzip,
   makeWrapper,
-  jdk8,
+  jdk17,
 }:
 
+let
+  jdk = jdk17.override { enableJavaFX = true; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pmd";
-  version = "6.55.0";
+  version = "7.25.0";
 
   src = fetchurl {
-    url = "https://github.com/pmd/pmd/releases/download/pmd_releases/${finalAttrs.version}/pmd-bin-${finalAttrs.version}.zip";
-    hash = "sha256-Iaz5bUPLQNWRyszMHCCmb8eW6t32nqYYEllER7rHoR0=";
+    url = "https://github.com/pmd/pmd/releases/download/pmd_releases%2F${finalAttrs.version}/pmd-dist-${finalAttrs.version}-bin.zip";
+    hash = "sha256-H86zAF6/1YDMmvpSQuB990gm7t6yJfI59QMIOEXXf8I=";
   };
 
   nativeBuildInputs = [
@@ -27,16 +30,20 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 bin/run.sh $out/libexec/pmd
+    install -Dm755 bin/pmd $out/libexec/pmd
     install -Dm644 lib/*.jar -t $out/lib/pmd
+    cp -r conf $out/lib/pmd-conf
 
     wrapProgram $out/libexec/pmd \
-        --prefix PATH : ${jdk8.jre}/bin \
-        --set LIB_DIR $out/lib/pmd
-
-    for app in pmd cpd cpdgui designer bgastviewer designerold ast-dump; do
-        makeWrapper $out/libexec/pmd $out/bin/$app --argv0 $app --add-flags $app
-    done
+        --prefix PATH : ${jdk}/bin \
+        --set LIB_DIR $out/lib/pmd \
+        --set CONF_DIR $out/lib/pmd-conf
+
+    makeWrapper $out/libexec/pmd $out/bin/pmd --argv0 pmd
+    makeWrapper $out/libexec/pmd $out/bin/cpd --argv0 cpd --add-flags cpd
+    makeWrapper $out/libexec/pmd $out/bin/cpdgui --argv0 cpdgui --add-flags cpd-gui
+    makeWrapper $out/libexec/pmd $out/bin/designer --argv0 designer --add-flags designer
+    makeWrapper $out/libexec/pmd $out/bin/ast-dump --argv0 ast-dump --add-flags ast-dump
 
     runHook postInstall
   '';
