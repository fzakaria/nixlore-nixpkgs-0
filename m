From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/62] isabelleComponents.bib2xhtml: init at 3.0-unstable-2019-03-04
Date: Sun, 27 Sep 2026 12:05:23 +0000
Message-ID: <567461.patch.baf59ba091d2@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/baf59ba091d2d53c0ecc5b1fd24e1abc211a9187
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 +-
 .../isabelleComponents/bib2xhtml/default.nix  | 82 +++++++++++++++++++
 .../is/isabelleComponents/components.nix      |  1 +
 3 files changed, 86 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/bib2xhtml/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 06289544554f..712148ba2078 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.bash_process
     isabelleComponents.scala
     isabelleComponents.kodkodi
+    isabelleComponents.bib2xhtml
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -106,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace etc/components \
       --replace-fail 'contrib/bash_process-20240326' '${isabelleComponents.bash_process.settings}' \
+      --replace-fail 'contrib/bib2xhtml-20190409' '${isabelleComponents.bib2xhtml.settings}' \
       --replace-fail 'contrib/csdp-6.1.1-1' '${isabelleComponents.csdp.settings}' \
       --replace-fail 'contrib/cvc5-1.2.0-1' '${isabelleComponents.cvc5.settings}' \
       --replace-fail 'contrib/e-3.2' '${isabelleComponents.e.settings}' \
@@ -128,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/jdk-21.0.9 contrib/kodkodi-1.5.7 contrib/nunchaku-0.5 \
            contrib/polyml-5.9.2-2 contrib/scala-3.3.4 contrib/spass-3.8ds-2 \
            contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
-           contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1
+           contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/bib2xhtml/default.nix b/pkgs/by-name/is/isabelleComponents/bib2xhtml/default.nix
new file mode 100644
index 000000000000..9a6ee1c9ada3
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/bib2xhtml/default.nix
@@ -0,0 +1,82 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  lib,
+  installShellFiles,
+  perlPackages,
+  writeTextFile,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bib2xhtml";
+  version = "3.0-unstable-2019-03-04";
+
+  outputs = [
+    "out"
+    "tex"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "dspinellis";
+    repo = "bib2xhtml";
+    rev = "ab8c90bfd8c037c44e2adc9a7b1a71ccf4ae8161";
+    hash = "sha256-dFn1uHGtvxwAnaNS4Hbdi4IrpLELYb4J2tJCCiF0KQo=";
+  };
+
+  postPatch = ''
+    mv bib2xhtml.man bib2xhtml.1
+  '';
+
+  nativeBuildInputs = [
+    perlPackages.perl
+    installShellFiles
+  ];
+
+  buildInputs = [
+    perlPackages.perl
+  ];
+
+  propagatedBuildInputs = [
+    perlPackages.PDFAPI2
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    perl gen-bst.pl
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $tex/bibtex/bst/bib2xhtml
+
+    install -Dm755 ./bib2xhtml.pl $out/bin/bib2xhtml
+    install -Dm755 ./bibsearch.pl $out/bin/bibsearch
+
+    install -m644 ./*.bst $tex/bibtex/bst/bib2xhtml
+
+    installManPage bib2xhtml.1
+
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "bib2xhtml-settings";
+    text = ''
+      ISABELLE_BIB2XHTML="${lib.getExe' finalAttrs.finalPackage "bib2xhtml"}"
+      BIB2XHTML_HOME="${finalAttrs.finalPackage.tex}/bibtex/bst/bib2xhtml"
+    '';
+    destination = "/etc/settings";
+  };
+
+  meta = {
+    description = "Convert BibTeX references into XHTML";
+    homepage = "http://www.spinellis.gr/sw/textproc/bib2xhtml/";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 91cb75e63390..349465062edf 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -6,6 +6,7 @@ lib.makeScope newScope (self: {
 
   # Components
   bash_process = self.callPackage ./bash_process { };
+  bib2xhtml = self.callPackage ./bib2xhtml { };
   csdp = self.callPackage ./csdp { };
   cvc5 = self.callPackage ./cvc5 { };
   e = self.callPackage ./e { };
