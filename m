From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/62] isabelleComponents.pdfjs: init at 5.4.394
Date: Sun, 27 Sep 2026 12:05:42 +0000
Message-ID: <567461.patch.99e24e0369da@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/99e24e0369da730c50f94341cdb580bb17bee03a
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 +-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/pdfjs/default.nix   | 57 +++++++++++++++++++
 3 files changed, 61 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/pdfjs/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 9382cdb0de95..f530283492bc 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.opam
     isabelleComponents.minisat
     isabelleComponents.mlton
+    isabelleComponents.pdfjs
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -149,6 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/opam-2.0.7' '${isabelleComponents.opam.settings}' \
       --replace-fail 'contrib/minisat-2.2.1-2' '${isabelleComponents.minisat.settings}' \
       --replace-fail 'contrib/mlton-20241230-1' '${isabelleComponents.mlton.settings}' \
+      --replace-fail 'contrib/pdfjs-5.4.394' '${isabelleComponents.pdfjs.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
@@ -170,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
            contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
            contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25 contrib/opam-2.0.7 \
-           contrib/minisat-2.2.1-1 contrib/mlton-20241230-1
+           contrib/minisat-2.2.1-1 contrib/mlton-20241230-1 contrib/pdfjs-5.4.394
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index bcbf3adb8e5a..68fe750e41e7 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -33,6 +33,7 @@ lib.makeScope newScope (self: {
   mlton = self.callPackage ./mlton { };
   nunchaku = self.callPackage ./nunchaku { };
   opam = self.callPackage ./opam { };
+  pdfjs = self.callPackage ./pdfjs { };
   polyml = self.callPackage ./polyml { };
   scala = self.callPackage ./scala { };
   setup = self.callPackage ./setup { };
diff --git a/pkgs/by-name/is/isabelleComponents/pdfjs/default.nix b/pkgs/by-name/is/isabelleComponents/pdfjs/default.nix
new file mode 100644
index 000000000000..ea4eee88194f
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/pdfjs/default.nix
@@ -0,0 +1,57 @@
+{
+  stdenvNoCC,
+  npmHooks,
+  fetchFromGitHub,
+  fetchNpmDeps,
+  nodejs,
+  writeTextFile,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pdfjs";
+  version = "5.4.394";
+
+  src = fetchFromGitHub {
+    owner = "mozilla";
+    repo = "pdf.js";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nIaRNF5a0Cy3wBbDHSdQEexoBx9Ssdb3XVXSPt0NDM0=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-QUn3gGZZNqJTopBX25bSTRir+IiRKYG42jJKtKFgDVw=";
+  };
+
+  npmFlags = [ "--ignore-scripts" ];
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    npx gulp generic
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/pdfjs
+    cp -r build/generic/{build,web} $out/share/pdfjs
+
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "pdfjs-settings";
+    text = ''
+      ISABELLE_PDFJS_HOME="${finalAttrs.finalPackage}/share/pdfjs"
+    '';
+    destination = "/etc/settings";
+  };
+})
