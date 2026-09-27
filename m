From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/62] isabelleComponents.zstd-jni: init at 1.5.7-6
Date: Sun, 27 Sep 2026 12:05:51 +0000
Message-ID: <567461.patch.ade964f2b259@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/ade964f2b25918abefdcdfa15d9e621d7043ce98
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  6 ++-
 .../is/isabelleComponents/components.nix      |  1 +
 .../isabelleComponents/zstd-jni/default.nix   | 46 +++++++++++++++++++
 3 files changed, 51 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/zstd-jni/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 34f1b6fd09ed..47389eb1d558 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -97,6 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.sqlite
     isabelleComponents.stack
     isabelleComponents.xz-java
+    isabelleComponents.zstd-jni
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -175,7 +176,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/vscode_extension-20251205' "# in vscodium settings" \
       --replace-fail 'contrib/vscodium-${isabelleComponents.vscodium.version}' '${isabelleComponents.vscodium.settings}' \
       --replace-fail 'contrib/xz-java-${isabelleComponents.xz-java.version}' '${isabelleComponents.xz-java.settings}' \
-      --replace-fail 'contrib/zipperposition-2.1-1' '${isabelleComponents.zipperposition.settings}'
+      --replace-fail 'contrib/zipperposition-2.1-1' '${isabelleComponents.zipperposition.settings}' \
+      --replace-fail 'contrib/zstd-jni-${isabelleComponents.zstd-jni.version}' '${isabelleComponents.zstd-jni.settings}'
 
     rm -rf contrib/bash_process-20240326 contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 \
            contrib/e-3.2 contrib/flatlaf-3.6.2 contrib/isabelle_setup-20250613 \
@@ -191,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394 \
            contrib/prismjs-1.30.0 contrib/postgresql-42.7.8 contrib/rsync-3.2.7-1 \
            contrib/smbc-0.4.1 contrib/solr-9.9.0 contrib/sqlite-3.51.0.0 contrib/stack-2.15.7 \
-           contrib/xz-java-1.10
+           contrib/xz-java-1.10 contrib/zstd-jni-1.5.7-6
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 51ee3f3530a3..3a9bd2f7d29b 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -53,4 +53,5 @@ lib.makeScope newScope (self: {
   xz-java = self.callPackage ./xz-java { };
   z3 = self.callPackage ./z3 { };
   zipperposition = self.callPackage ./zipperposition { };
+  zstd-jni = self.callPackage ./zstd-jni { };
 })
diff --git a/pkgs/by-name/is/isabelleComponents/zstd-jni/default.nix b/pkgs/by-name/is/isabelleComponents/zstd-jni/default.nix
new file mode 100644
index 000000000000..15507e2fc7f5
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/zstd-jni/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  writeTextFile,
+  autoPatchelfHook,
+  isabelle,
+}:
+
+let
+  inherit (isabelle) platform;
+  inherit (stdenvNoCC.hostPlatform) isDarwin extensions;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "zstd-jni";
+  version = "1.5.7-6";
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/zstd-jni-${finalAttrs.version}.tar.gz";
+    hash = "sha256-dYqd//VkrvHYNScz4MNINhx7q/0RM8joYDC/NL+DBmc=";
+  };
+
+  nativeBuildInputs = lib.optionals (!isDarwin) [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib" "$out/${platform}"
+    cp lib/*.jar "$out/lib"
+    cp ${platform}/*${extensions.sharedLibrary} "$out/${platform}"
+
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "zstd-jni-settings";
+    text = ''
+      ISABELLE_ZSTD_HOME="${finalAttrs.finalPackage}"
+
+      classpath "$ISABELLE_ZSTD_HOME/lib/zstd-jni-${finalAttrs.version}.jar"
+    '';
+    destination = "/etc/settings";
+  };
+})
