From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/62] isabelleComponents.jfreechart: init at 1.5.3
Date: Sun, 27 Sep 2026 12:05:32 +0000
Message-ID: <567461.patch.755371af9b17@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/755371af9b179bf3a5769907468e356c69aa9802
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 ++-
 .../is/isabelleComponents/components.nix      |  1 +
 .../isabelleComponents/jfreechart/default.nix | 35 +++++++++++++++++++
 3 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/jfreechart/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index d113efcfed6a..f640b334565a 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.foiltex
     isabelleComponents.javamail
     isabelleComponents.jedit
+    isabelleComponents.jfreechart
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -128,6 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/javamail-${isabelleComponents.javamail.version}' '${isabelleComponents.javamail.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/jedit-${isabelleComponents.jedit.version}' '${isabelleComponents.jedit.settings}' \
+      --replace-fail 'contrib/jfreechart-${isabelleComponents.jfreechart.version}' '${isabelleComponents.jfreechart.settings}' \
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
@@ -147,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409 \
            contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0 \
            contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
-           contrib/javamail-20251022 contrib/jedit-20251128
+           contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 075d5cbb6234..424ccae00e29 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -21,6 +21,7 @@ lib.makeScope newScope (self: {
   javamail = self.callPackage ./javamail { };
   jdk = self.callPackage ./jdk { };
   jedit = self.callPackage ./jedit { };
+  jfreechart = self.callPackage ./jfreechart { };
   kodkodi = self.callPackage ./kodkodi { };
   nunchaku = self.callPackage ./nunchaku { };
   polyml = self.callPackage ./polyml { };
diff --git a/pkgs/by-name/is/isabelleComponents/jfreechart/default.nix b/pkgs/by-name/is/isabelleComponents/jfreechart/default.nix
new file mode 100644
index 000000000000..81b759538589
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/jfreechart/default.nix
@@ -0,0 +1,35 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  writeTextFile,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jfreechart";
+  version = "1.5.3";
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/jfreechart-${finalAttrs.version}.tar.gz";
+    hash = "sha256-39Un5RC9xi6252ZsPaUm2SDr3GaFc1KLvEJ+cphwEbs=";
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
+    name = "jfreechart-settings";
+    text = ''
+      JFREECHART_HOME="${finalAttrs.finalPackage}"
+
+      classpath "$JFREECHART_HOME/lib/iText-2.1.5.jar"
+      classpath "$JFREECHART_HOME/lib/jfreechart-1.5.3.jar"
+    '';
+    destination = "/etc/settings";
+  };
+})
