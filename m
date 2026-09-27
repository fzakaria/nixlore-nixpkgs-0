From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/62] isabelleComponents.foiltex: init at 2.1.4b
Date: Sun, 27 Sep 2026 12:05:28 +0000
Message-ID: <567461.patch.cce4790af168@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/cce4790af168b95f7b2916c1c99450bd7eefc7f5
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |   4 +-
 .../is/isabelleComponents/components.nix      |   1 +
 .../is/isabelleComponents/foiltex/default.nix | 101 ++++++++++++++++++
 3 files changed, 105 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/foiltex/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 0c4993885435..e42894d68ee7 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.elm
     isabelleComponents.eptcs
     isabelleComponents.find_facts_web
+    isabelleComponents.foiltex
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -119,6 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/eptcs-1.7.0' '${isabelleComponents.eptcs.settings}' \
       --replace-fail 'contrib/find_facts_web-${isabelleComponents.find_facts_web.version}' '${isabelleComponents.find_facts_web.settings}' \
       --replace-fail 'contrib/flatlaf-${isabelleComponents.flatlaf.version}' '${isabelleComponents.flatlaf.settings}' \
+      --replace-fail 'contrib/foiltex-${isabelleComponents.foiltex.version}' '${isabelleComponents.foiltex.settings}' \
       --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
@@ -139,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
            contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409 \
            contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0 \
-           contrib/find_facts_web-20251022
+           contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 9744585b8476..568b623f92db 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -15,6 +15,7 @@ lib.makeScope newScope (self: {
   eptcs = self.callPackage ./eptcs { };
   find_facts_web = self.callPackage ./find_facts_web { };
   flatlaf = self.callPackage ./flatlaf { };
+  foiltex = self.callPackage ./foiltex { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   jdk = self.callPackage ./jdk { };
   kodkodi = self.callPackage ./kodkodi { };
diff --git a/pkgs/by-name/is/isabelleComponents/foiltex/default.nix b/pkgs/by-name/is/isabelleComponents/foiltex/default.nix
new file mode 100644
index 000000000000..7ce660752b5b
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/foiltex/default.nix
@@ -0,0 +1,101 @@
+{
+  stdenvNoCC,
+  lib,
+  writableTmpDirAsHomeHook,
+  fetchurl,
+  texliveSmall,
+  writeTextFile,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "latex-foiltex";
+  version = "2.1.4b";
+
+  outputs = [
+    "tex"
+    "texdoc"
+  ];
+
+  srcs = [
+    (fetchurl {
+      url = "http://mirrors.ctan.org/macros/latex/contrib/foiltex/foiltex.dtx";
+      hash = "sha256-/2I2xHXpZi0S988uFsGuPV6hhMw8e0U5m/P8myf42R0=";
+    })
+    (fetchurl {
+      url = "http://mirrors.ctan.org/macros/latex/contrib/foiltex/foiltex.ins";
+      hash = "sha256-KTm3pkd+Cpu0nSE2WfsNEa56PeXBaNfx/sOO2Vv0kyc=";
+    })
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    for _src in $srcs; do
+      cp "$_src" $(stripHash "$_src")
+    done
+
+    runHook postUnpack
+  '';
+
+  nativeBuildInputs = [
+    (texliveSmall.withPackages (
+      ps: with ps; [
+        cm-super
+        hypdoc
+        latexmk
+      ]
+    ))
+    writableTmpDirAsHomeHook # Need a writable $HOME for latexmk
+  ];
+
+  # multiple-outputs.sh fails if $out is not defined
+  preHook = ''
+    out="''${tex-}"
+  '';
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Generate the style files
+    latex foiltex.ins
+
+    # Generate the documentation
+    latexmk -pdf foiltex.dtx
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    path="$tex/tex/latex/foiltex"
+    mkdir -p "$path"
+    cp *.{cls,def,clo,sty} "$path/"
+
+    path="$texdoc/doc/tex/latex/foiltex"
+    mkdir -p "$path"
+    cp *.pdf "$path/"
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tlDeps = ps: [ ps.latex ];
+    settings = writeTextFile {
+      name = "foiltex-settings";
+      text = ''
+        ISABELLE_FOILTEX_HOME="${finalAttrs.finalPackage.tex}/tex/latex/foiltex"
+      '';
+      destination = "/etc/settings";
+    };
+  };
+
+  meta = {
+    description = "LaTeX2e class for overhead transparencies";
+    homepage = "https://ctan.org/pkg/foiltex";
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    platforms = lib.platforms.all;
+  };
+})
