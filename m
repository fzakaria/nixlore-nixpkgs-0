From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/62] isabelleComponents.sqlite: init at 3.51.0.0
Date: Sun, 27 Sep 2026 12:05:48 +0000
Message-ID: <567461.patch.f230f1605684@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/f230f1605684f2eadec9cbc8ee0c58ae4872c34b
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 +-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/sqlite/default.nix  | 48 +++++++++++++++++++
 3 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/sqlite/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 459157c84b8a..bd80ac437265 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -94,6 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.rsync
     isabelleComponents.smbc
     isabelleComponents.solr
+    isabelleComponents.sqlite
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -165,6 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/smbc-0.4.1' '${isabelleComponents.smbc.settings}' \
       --replace-fail 'contrib/solr-${isabelleComponents.solr.version}' '${isabelleComponents.solr.settings}' \
       --replace-fail 'contrib/spass-3.8ds-2' '${isabelleComponents.spass.settings}' \
+      --replace-fail 'contrib/sqlite-${isabelleComponents.sqlite.version}' '${isabelleComponents.sqlite.settings}' \
       --replace-fail 'contrib/vampire-4.8' '${isabelleComponents.vampire.settings}' \
       --replace-fail 'contrib/verit-2021.06.2-rmx-3' '${isabelleComponents.verit.settings}' \
       --replace-fail 'contrib/vscode_extension-20251205' "# in vscodium settings" \
@@ -184,7 +186,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
            contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394 \
            contrib/prismjs-1.30.0 contrib/postgresql-42.7.8 contrib/rsync-3.2.7-1 \
-           contrib/smbc-0.4.1 contrib/solr-9.9.0
+           contrib/smbc-0.4.1 contrib/solr-9.9.0 contrib/sqlite-3.51.0.0
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 2b54adea56d8..f7e3d9d7779f 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -44,6 +44,7 @@ lib.makeScope newScope (self: {
   smbc = self.callPackage ./smbc { };
   solr = self.callPackage ./solr { };
   spass = self.callPackage ./spass { };
+  sqlite = self.callPackage ./sqlite { };
   vampire = self.callPackage ./vampire { };
   verit = self.callPackage ./verit { };
   vscode_extension = self.callPackage ./vscode_extension { };
diff --git a/pkgs/by-name/is/isabelleComponents/sqlite/default.nix b/pkgs/by-name/is/isabelleComponents/sqlite/default.nix
new file mode 100644
index 000000000000..f78656a09733
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/sqlite/default.nix
@@ -0,0 +1,48 @@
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
+  inherit (stdenvNoCC.hostPlatform) extensions isDarwin;
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "sqlite";
+  version = "3.51.0.0";
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/sqlite-${finalAttrs.version}.tar.gz";
+    hash = "sha256-gVhpKcOHS6Z/Y1q/Q4ntXHdvxhf0kAdMQLABtaFISPg=";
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
+    name = "sqlite-settings";
+    text = ''
+      ISABELLE_SQLITE_HOME="${finalAttrs.finalPackage}"
+
+      classpath "$ISABELLE_SQLITE_HOME/lib/sqlite-jdbc-${finalAttrs.version}.jar"
+      classpath "$ISABELLE_SQLITE_HOME/lib/slf4j-api-2.0.17.jar"
+      classpath "$ISABELLE_SQLITE_HOME/lib/slf4j-nop-2.0.17.jar"
+    '';
+    destination = "/etc/settings";
+  };
+})
