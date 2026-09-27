From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/62] isabelleComponents.eptcs: init at 1.7.0
Date: Sun, 27 Sep 2026 12:05:26 +0000
Message-ID: <567461.patch.e9cca84c013b@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/e9cca84c013b089992aaf3b4bc57ad0b0320e522
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 +-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/eptcs/default.nix   | 74 +++++++++++++++++++
 3 files changed, 78 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/eptcs/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 11ca83e37b85..0e94a573b72f 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.kodkodi
     isabelleComponents.bib2xhtml
     isabelleComponents.elm
+    isabelleComponents.eptcs
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -114,6 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
       --replace-fail 'contrib/easychair-3.5' '${isabelleComponents.easychair.settings}' \
       --replace-fail 'contrib/elm-0.19.1' '${isabelleComponents.elm.settings}' \
+      --replace-fail 'contrib/eptcs-1.7.0' '${isabelleComponents.eptcs.settings}' \
       --replace-fail 'contrib/flatlaf-${isabelleComponents.flatlaf.version}' '${isabelleComponents.flatlaf.settings}' \
       --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
@@ -134,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/polyml-5.9.2-2 contrib/scala-3.3.4 contrib/spass-3.8ds-2 \
            contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
            contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409 \
-           contrib/easychair-3.5 contrib/elm-0.19.1
+           contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 56248b17b27c..fe850e043736 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -12,6 +12,7 @@ lib.makeScope newScope (self: {
   e = self.callPackage ./e { };
   easychair = self.callPackage ./easychair { };
   elm = self.callPackage ./elm { };
+  eptcs = self.callPackage ./eptcs { };
   flatlaf = self.callPackage ./flatlaf { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
diff --git a/pkgs/by-name/is/isabelleComponents/eptcs/default.nix b/pkgs/by-name/is/isabelleComponents/eptcs/default.nix
new file mode 100644
index 000000000000..0d084bbca310
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/eptcs/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenvNoCC,
+  writableTmpDirAsHomeHook,
+  fetchFromGitHub,
+  texliveSmall,
+  writeTextFile,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "latex-eptcs";
+  version = "1.7.0";
+
+  outputs = [
+    "out"
+    "tex"
+    "texdoc"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "EPTCS";
+    repo = "style";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d8dKVVgCnmk8Acz5VvOCJMlZv3QWpupjQH0Egi1vc/Y=";
+  };
+
+  nativeBuildInputs = [
+    (texliveSmall.withPackages (
+      ps: with ps; [
+        rsfs
+        latex-uni8
+        underscore
+        latexmk
+      ]
+    ))
+    writableTmpDirAsHomeHook # Need a writable $HOME for latexmk
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $tex/tex/latex/eptcs $tex/bibtex/bst/eptcs
+    install -m644 *.{cls,def,clo,sty} $tex/tex/latex/eptcs
+    install -m644 *.bst $tex/bibtex/bst/eptcs
+
+    mkdir -p $texdoc/doc/tex/latex/eptcs
+    install -m644 *.pdf $texdoc/doc/tex/latex/eptcs
+
+    mkdir -p $out
+    ln -s $tex/tex/latex/eptcs/eptcs.cls $out/eptcs.cls
+    ln -s $tex/bibtex/bst/eptcs/eptcs.bst $out/eptcs.bst
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tlDeps = ps: [ ps.latex ];
+    settings = writeTextFile {
+      name = "eptcs-settings";
+      text = ''
+        ISABELLE_EPTCS_HOME="${finalAttrs.finalPackage}"
+      '';
+      destination = "/etc/settings";
+    };
+  };
+
+  meta = {
+    description = "EPTCS LaTeX style files";
+    homepage = "http://style.eptcs.org/";
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    license = lib.licenses.cc-by-40;
+    platforms = lib.platforms.all;
+  };
+})
