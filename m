From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/62] isabelleComponents.jsvg: init at 2.0.0
Date: Sun, 27 Sep 2026 12:05:36 +0000
Message-ID: <567461.patch.dd22dc09113e@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/dd22dc09113e5e47a329cb85ba21aa4834d949d0
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix               |  5 ++++-
 pkgs/by-name/is/isabelleComponents/components.nix  |  1 +
 .../by-name/is/isabelleComponents/jsvg/default.nix | 14 ++++++++++++++
 3 files changed, 19 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/jsvg/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index d4c18b1f0a01..5ee4bd684d74 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -82,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.fonts
     isabelleComponents.jsoup
     isabelleComponents.jortho
+    isabelleComponents.jsvg
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -135,6 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/jedit-${isabelleComponents.jedit.version}' '${isabelleComponents.jedit.settings}' \
       --replace-fail 'contrib/jfreechart-${isabelleComponents.jfreechart.version}' '${isabelleComponents.jfreechart.settings}' \
       --replace-fail 'contrib/jortho-1.0-2' '${isabelleComponents.jortho.settings}' \
+      --replace-fail 'contrib/jsvg-2.0.0' '${isabelleComponents.jsvg.settings}' \
       --replace-fail 'contrib/jsoup-${isabelleComponents.jsoup.version}' '${isabelleComponents.jsoup.settings}' \
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
@@ -156,7 +158,8 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0 \
            contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
            contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
-           contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2
+           contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2 \
+           contrib/jsvg-2.0.0
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 1c4e99e37ed5..65add0781add 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -24,6 +24,7 @@ lib.makeScope newScope (self: {
   jedit = self.callPackage ./jedit { };
   jfreechart = self.callPackage ./jfreechart { };
   jortho = self.callPackage ./jortho { };
+  jsvg = self.callPackage ./jsvg { };
   jsoup = self.callPackage ./jsoup { };
   kodkodi = self.callPackage ./kodkodi { };
   nunchaku = self.callPackage ./nunchaku { };
diff --git a/pkgs/by-name/is/isabelleComponents/jsvg/default.nix b/pkgs/by-name/is/isabelleComponents/jsvg/default.nix
new file mode 100644
index 000000000000..63b57f4dfc1e
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/jsvg/default.nix
@@ -0,0 +1,14 @@
+{ fetchMavenArtifact, addSettings }:
+
+addSettings
+  (fetchMavenArtifact {
+    groupId = "com.github.weisj";
+    artifactId = "jsvg";
+    version = "2.0.0";
+    hash = "sha256-gfya2lefw/SSTsNfkEwEPeE+6PuigDIuY4xwkgBvG1I=";
+  })
+  (finalAttrs: ''
+    ISABELLE_JSVG_HOME="${finalAttrs.finalPackage}"
+
+    classpath "$ISABELLE_JSVG_HOME/share/java/jsvg-${finalAttrs.version}.jar";
+  '')
