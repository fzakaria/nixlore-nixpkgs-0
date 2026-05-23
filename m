From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikz-uml: init at 2.0a
Date: Sat, 23 May 2026 18:26:10 +0000
Message-ID: <523436.patch.74fecfad8818@nixpkgs.nixlore.dev>
In-Reply-To: <523436@nixpkgs.nixlore.dev>
References: <523436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523436/commits/74fecfad8818a645c0acfe0af240c9a59dc1882b
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tikz-uml/package.nix | 58 ++++++++++++++++++++
 pkgs/by-name/ti/tikz-uml/test.nix    | 80 ++++++++++++++++++++++++++++
 2 files changed, 138 insertions(+)
 create mode 100644 pkgs/by-name/ti/tikz-uml/package.nix
 create mode 100644 pkgs/by-name/ti/tikz-uml/test.nix

diff --git a/pkgs/by-name/ti/tikz-uml/package.nix b/pkgs/by-name/ti/tikz-uml/package.nix
new file mode 100644
index 000000000000..4e3607a7e653
--- /dev/null
+++ b/pkgs/by-name/ti/tikz-uml/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+  callPackage,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tikz-uml";
+  version = "2.0a";
+  outputs = [
+    "tex"
+    "texdoc"
+  ];
+  src = fetchFromGitLab {
+    domain = "plmlab.math.cnrs.fr";
+    owner = "tikzuml";
+    repo = "tikzuml";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-eSD5wbL7jWCt4Pv8XBXcPqBPFmwdRIeIaZ0iex18sZo=";
+  };
+
+  # https://tikzuml.pages.math.cnrs.fr/userguide/requirements.html
+  passthru.tlDeps =
+    ps: with ps; [
+      pgf # for tikz
+      #ifthen is part of LaTeX
+      xstring
+      tools # for calc
+      pgfopts
+    ];
+
+  # multiple-outputs.sh fails if $out is not defined
+  preHook = ''
+    out="''${tex-}"
+  '';
+  dontConfigure = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 $src/*.sty -t "$tex/tex/latex/${finalAttrs.pname}"
+    install -Dm644 $src/doc/*.pdf -t "$texdoc/doc/tex/latex/${finalAttrs.pname}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "TikZ extension to manage common UML diagrams";
+    license = lib.licenses.lppl13c;
+    homepage = "https://tikzuml.pages.math.cnrs.fr/";
+    maintainers = [ lib.maintainers.haansn08 ];
+  };
+
+  passthru.tests.umlseqdiag = callPackage ./test.nix { tikz-uml = finalAttrs.finalPackage; };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+})
diff --git a/pkgs/by-name/ti/tikz-uml/test.nix b/pkgs/by-name/ti/tikz-uml/test.nix
new file mode 100644
index 000000000000..4a8e7382928a
--- /dev/null
+++ b/pkgs/by-name/ti/tikz-uml/test.nix
@@ -0,0 +1,80 @@
+{
+  runCommand,
+  tikz-uml,
+  texliveSmall,
+}:
+runCommand "test.pdf"
+  {
+    nativeBuildInputs = [ (texliveSmall.withPackages (_: [ tikz-uml ])) ];
+    strictDeps = true;
+  }
+  ''
+    cat >test.tex <<EOF
+    \documentclass[a4paper,11pt, svgnames]{article}
+    \usepackage{tikz-uml}
+
+    \textwidth 18.5cm
+    \textheight 25.5cm
+    \hoffset=-2.9cm
+    \voffset=-2.9cm
+
+    \sloppy
+    \hyphenpenalty 10000000
+
+    \date{}
+    \title{}
+    \author{}
+
+
+    \begin{document}
+
+    \begin{center}
+    \begin{tikzpicture}
+    \begin{umlseqdiag}
+    \umlactor[class=A]{a}
+    \umldatabase[class=B, fill=blue!20]{b}
+    \umlmulti[class=C]{c}
+    \umlobject[class=D]{d}
+    \begin{umlcall}[op=opa(), type=synchron, return=0]{a}{b}
+    \begin{umlfragment}
+    \begin{umlcall}[op=opb(), type=synchron, return=1]{b}{c}
+    \begin{umlfragment}[type=alt, label=condition, inner xsep=8, fill=green!10]
+    \begin{umlcall}[op=opc(), type=asynchron, fill=red!10]{c}{d}
+    \end{umlcall}
+    \begin{umlcall}[type=return]{c}{b}
+    \end{umlcall}
+    \umlfpart[default]
+    \begin{umlcall}[op=opd(), type=synchron, return=3]{c}{d}
+    \end{umlcall}
+    \end{umlfragment}
+    \end{umlcall}
+    \end{umlfragment}
+    \begin{umlfragment}
+    \begin{umlcallself}[op=ope(), type=synchron, return=4]{b}
+    \begin{umlfragment}[type=assert]
+    \begin{umlcall}[op=opf(), type=synchron, return=5]{b}{c}
+    \end{umlcall}
+    \end{umlfragment}
+    \end{umlcallself}
+    \end{umlfragment}
+    \end{umlcall}
+    \umlcreatecall[class=E,x=8]{a}{e}
+    \begin{umlfragment}
+    \begin{umlcall}[op=opg(), name=test, type=synchron, return=6, dt=7, fill=red!10]{a}{e}
+    \umlcreatecall[class=F, stereo=boundary, x=12]{e}{f}
+    \end{umlcall}
+    \begin{umlcall}[op=oph(), type=synchron, return=7]{a}{e}
+    \end{umlcall}
+    \end{umlfragment}
+    \end{umlseqdiag}
+    \end{tikzpicture}
+
+    \begin{tikzpicture}
+    \end{tikzpicture}
+    \end{center}
+    \end{document}
+    EOF
+
+    pdflatex test.tex
+    cp test.pdf $out
+  ''
