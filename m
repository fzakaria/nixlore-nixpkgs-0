From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/62] isabelleComponents.lipics: init at 3.1.3
Date: Sun, 27 Sep 2026 12:05:37 +0000
Message-ID: <567461.patch.bdf12c4d9379@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/bdf12c4d93793bda4c74d6ad776cd96e083c0fd1
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 +-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/lipics/default.nix  | 45 +++++++++++++++++++
 3 files changed, 49 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/lipics/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 5ee4bd684d74..a2727121622d 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -83,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.jsoup
     isabelleComponents.jortho
     isabelleComponents.jsvg
+    isabelleComponents.lipics
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -139,6 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/jsvg-2.0.0' '${isabelleComponents.jsvg.settings}' \
       --replace-fail 'contrib/jsoup-${isabelleComponents.jsoup.version}' '${isabelleComponents.jsoup.settings}' \
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
+      --replace-fail 'contrib/lipics-3.1.3-1' '${isabelleComponents.lipics.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
@@ -159,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
            contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
            contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
-           contrib/jsvg-2.0.0
+           contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 65add0781add..206fc36957ad 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -27,6 +27,7 @@ lib.makeScope newScope (self: {
   jsvg = self.callPackage ./jsvg { };
   jsoup = self.callPackage ./jsoup { };
   kodkodi = self.callPackage ./kodkodi { };
+  lipics = self.callPackage ./lipics { };
   nunchaku = self.callPackage ./nunchaku { };
   polyml = self.callPackage ./polyml { };
   scala = self.callPackage ./scala { };
diff --git a/pkgs/by-name/is/isabelleComponents/lipics/default.nix b/pkgs/by-name/is/isabelleComponents/lipics/default.nix
new file mode 100644
index 000000000000..3d49913e3795
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/lipics/default.nix
@@ -0,0 +1,45 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  writeTextFile,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "latex-lipics";
+  version = "3.1.3";
+
+  outputs = [ "tex" ];
+
+  src = fetchFromGitHub {
+    owner = "dagstuhl-publishing";
+    repo = "styles";
+    tag = "v2021.2.3";
+    hash = "sha256-zg5dIpTxXD0Z+VyhOCTK+AZnbqjAnk7ntrm3IL6vIb4=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/LIPIcs";
+
+  # multiple-outputs.sh fails if $out is not defined
+  preHook = ''
+    out="''${tex-}"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/tex/latex/lipics
+    install -m644 authors/lipics-v2021.cls editors/lipicsmaster-v2021.cls $out/tex/latex/lipics
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tlDeps = ps: [ ps.latex ];
+    settings = writeTextFile {
+      name = "lipics-settings";
+      text = ''
+        ISABELLE_LIPICS_HOME="${finalAttrs.finalPackage.tex}/tex/latex/lipics"
+      '';
+      destination = "/etc/settings";
+    };
+  };
+})
