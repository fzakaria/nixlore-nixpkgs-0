From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/62] isabelleComponents.llncs: init at 2.26
Date: Sun, 27 Sep 2026 12:05:38 +0000
Message-ID: <567461.patch.0005889a2cf0@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/0005889a2cf0762efb87af27e26c4528bfd818d9
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix               |  4 +++-
 pkgs/by-name/is/isabelleComponents/components.nix  |  1 +
 .../is/isabelleComponents/llncs/default.nix        | 14 ++++++++++++++
 3 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/llncs/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index a2727121622d..7ebeeee500f6 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -84,6 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.jortho
     isabelleComponents.jsvg
     isabelleComponents.lipics
+    isabelleComponents.llncs
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -141,6 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/jsoup-${isabelleComponents.jsoup.version}' '${isabelleComponents.jsoup.settings}' \
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
       --replace-fail 'contrib/lipics-3.1.3-1' '${isabelleComponents.lipics.settings}' \
+      --replace-fail 'contrib/llncs-2.25' '${isabelleComponents.llncs.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
       --replace-fail 'contrib/scala-${isabelleComponents.scala.version}' '${isabelleComponents.scala.settings}' \
@@ -161,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
            contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
            contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
-           contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1
+           contrib/jsvg-2.0.0 contrib/lipics-3.1.3-1 contrib/llncs-2.25
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 206fc36957ad..3f1ec71e9275 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -28,6 +28,7 @@ lib.makeScope newScope (self: {
   jsoup = self.callPackage ./jsoup { };
   kodkodi = self.callPackage ./kodkodi { };
   lipics = self.callPackage ./lipics { };
+  llncs = self.callPackage ./llncs { };
   nunchaku = self.callPackage ./nunchaku { };
   polyml = self.callPackage ./polyml { };
   scala = self.callPackage ./scala { };
diff --git a/pkgs/by-name/is/isabelleComponents/llncs/default.nix b/pkgs/by-name/is/isabelleComponents/llncs/default.nix
new file mode 100644
index 000000000000..023db866b466
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/llncs/default.nix
@@ -0,0 +1,14 @@
+{
+  texlivePackages,
+  runCommand,
+  addSettings,
+}:
+addSettings
+  (runCommand "llncs" { } ''
+    mkdir -p $out
+    ln -s ${texlivePackages.llncs.tex}/tex/latex/llncs/llncs.cls $out/llncs.cls
+    ln -s ${texlivePackages.llncs.tex}/bibtex/bst/llncs/splncs04.bst $out/splncs04.bst
+  '')
+  (finalAttrs: ''
+    ISABELLE_LLNCS_HOME=${finalAttrs.finalPackage}
+  '')
