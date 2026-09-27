From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/62] isabelleComponents.jedit: init at 20251128
Date: Sun, 27 Sep 2026 12:05:31 +0000
Message-ID: <567461.patch.a71c1a1ef526@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/a71c1a1ef526606d20e3838be84e2f631c7f7fe5
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 +-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/jedit/default.nix   | 43 +++++++++++++++++++
 3 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/jedit/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index f6fde573040a..d113efcfed6a 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.find_facts_web
     isabelleComponents.foiltex
     isabelleComponents.javamail
+    isabelleComponents.jedit
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -126,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
       --replace-fail 'contrib/javamail-${isabelleComponents.javamail.version}' '${isabelleComponents.javamail.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
+      --replace-fail 'contrib/jedit-${isabelleComponents.jedit.version}' '${isabelleComponents.jedit.settings}' \
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
@@ -145,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409 \
            contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0 \
            contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
-           contrib/javamail-20251022
+           contrib/javamail-20251022 contrib/jedit-20251128
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 9c23ac8021e0..075d5cbb6234 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -20,6 +20,7 @@ lib.makeScope newScope (self: {
   isabelle-linter = self.callPackage ./isabelle-linter { };
   javamail = self.callPackage ./javamail { };
   jdk = self.callPackage ./jdk { };
+  jedit = self.callPackage ./jedit { };
   kodkodi = self.callPackage ./kodkodi { };
   nunchaku = self.callPackage ./nunchaku { };
   polyml = self.callPackage ./polyml { };
diff --git a/pkgs/by-name/is/isabelleComponents/jedit/default.nix b/pkgs/by-name/is/isabelleComponents/jedit/default.nix
new file mode 100644
index 000000000000..9b42ff8901b9
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/jedit/default.nix
@@ -0,0 +1,43 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  writeTextFile,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jedit";
+  version = "20251128";
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/jedit-${finalAttrs.version}.tar.gz";
+    hash = "sha256-3Hv6rvD+XP1e25TCSJKIcC92+ZUeA+N2BS8eb1DVny4=";
+  };
+  sourceRoot = "jedit-${finalAttrs.version}/jedit5.7.0-patched";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/{doc,java,jedit}
+    cp jedit.jar $out/share/java
+    cp -r jars keymaps macros modes properties startup $out/share/jedit
+    cp -r doc/* $out/share/doc
+
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "jedit-settings";
+    text = ''
+      JEDIT_HOME="${finalAttrs.finalPackage}/share/jedit"
+      JEDIT_JAR_HOME="${finalAttrs.finalPackage}/share/java"
+      JEDIT_JARS="$JEDIT_HOME/jars/CommonControls.jar:$JEDIT_HOME/jars/Console.jar:$JEDIT_HOME/jars/ErrorList.jar:$JEDIT_HOME/jars/Highlight.jar:$JEDIT_HOME/jars/QuickNotepad.jar:$JEDIT_HOME/jars/SideKick.jar:$JEDIT_HOME/jars/jsr305-3.0.2.jar:$JEDIT_HOME/jars/kappalayout.jar"
+      JEDIT_JAR="$JEDIT_JAR_HOME/jedit.jar"
+      classpath "$JEDIT_JAR"
+
+      JEDIT_SETTINGS="$ISABELLE_HOME_USER/jedit"
+
+      ISABELLE_DOCS="$ISABELLE_DOCS:${finalAttrs.finalPackage}/share/doc"
+    '';
+    destination = "/etc/settings";
+  };
+})
