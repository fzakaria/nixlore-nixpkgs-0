From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/62] isabelleComponents.xz-java: init at 1.10
Date: Sun, 27 Sep 2026 12:05:50 +0000
Message-ID: <567461.patch.8067de842e8e@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/8067de842e8e0df57a5c89d787fb4e2fb333522b
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  5 ++-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/xz-java/default.nix | 34 +++++++++++++++++++
 3 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/xz-java/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index a829ba5e6802..34f1b6fd09ed 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.solr
     isabelleComponents.sqlite
     isabelleComponents.stack
+    isabelleComponents.xz-java
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -173,6 +174,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}' \
       --replace-fail 'contrib/vscode_extension-20251205' "# in vscodium settings" \
       --replace-fail 'contrib/vscodium-${isabelleComponents.vscodium.version}' '${isabelleComponents.vscodium.settings}' \
+      --replace-fail 'contrib/xz-java-${isabelleComponents.xz-java.version}' '${isabelleComponents.xz-java.settings}' \
       --replace-fail 'contrib/zipperposition-2.1-1' '${isabelleComponents.zipperposition.settings}'
 
     rm -rf contrib/bash_process-20240326 contrib/csdp-6.1.1-1 contrib/cvc5-1.2.0-1 \
@@ -188,7 +190,8 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
            contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394 \
            contrib/prismjs-1.30.0 contrib/postgresql-42.7.8 contrib/rsync-3.2.7-1 \
-           contrib/smbc-0.4.1 contrib/solr-9.9.0 contrib/sqlite-3.51.0.0 contrib/stack-2.15.7
+           contrib/smbc-0.4.1 contrib/solr-9.9.0 contrib/sqlite-3.51.0.0 contrib/stack-2.15.7 \
+           contrib/xz-java-1.10
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index b0ede7077b47..51ee3f3530a3 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -50,6 +50,7 @@ lib.makeScope newScope (self: {
   verit = self.callPackage ./verit { };
   vscode_extension = self.callPackage ./vscode_extension { };
   vscodium = self.callPackage ./vscodium { };
+  xz-java = self.callPackage ./xz-java { };
   z3 = self.callPackage ./z3 { };
   zipperposition = self.callPackage ./zipperposition { };
 })
diff --git a/pkgs/by-name/is/isabelleComponents/xz-java/default.nix b/pkgs/by-name/is/isabelleComponents/xz-java/default.nix
new file mode 100644
index 000000000000..e6afc328fc7e
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/xz-java/default.nix
@@ -0,0 +1,34 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  writeTextFile,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "xz-java";
+  version = "1.10";
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/xz-java-${finalAttrs.version}.tar.gz";
+    hash = "sha256-4jXZVRB31g0uA9L6wP9hGqVzBPPSQ/tS+M9obxIVF0Q=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp lib/*.jar $out/lib
+
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "xz-java-settings";
+    text = ''
+      ISABELLE_XZ_HOME="${finalAttrs.finalPackage}"
+
+      classpath "$ISABELLE_XZ_HOME/lib/xz-1.10.jar"
+    '';
+    destination = "/etc/settings";
+  };
+})
