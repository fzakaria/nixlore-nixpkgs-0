From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/62] isabelleComponents.jortho: init at 1.0
Date: Sun, 27 Sep 2026 12:05:35 +0000
Message-ID: <567461.patch.e70193b9e05b@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/e70193b9e05bc7cdaa5e26da4588a90dd0e35ccc
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 +-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/jortho/default.nix  | 46 +++++++++++++++++++
 3 files changed, 50 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/jortho/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 095baf56067a..d4c18b1f0a01 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.jfreechart
     isabelleComponents.fonts
     isabelleComponents.jsoup
+    isabelleComponents.jortho
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -133,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/jedit-${isabelleComponents.jedit.version}' '${isabelleComponents.jedit.settings}' \
       --replace-fail 'contrib/jfreechart-${isabelleComponents.jfreechart.version}' '${isabelleComponents.jfreechart.settings}' \
+      --replace-fail 'contrib/jortho-1.0-2' '${isabelleComponents.jortho.settings}' \
       --replace-fail 'contrib/jsoup-${isabelleComponents.jsoup.version}' '${isabelleComponents.jsoup.settings}' \
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
@@ -154,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0 \
            contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
            contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
-           contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2
+           contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2 contrib/jortho-1.0-2
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 0f3200318a6b..1c4e99e37ed5 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -23,6 +23,7 @@ lib.makeScope newScope (self: {
   jdk = self.callPackage ./jdk { };
   jedit = self.callPackage ./jedit { };
   jfreechart = self.callPackage ./jfreechart { };
+  jortho = self.callPackage ./jortho { };
   jsoup = self.callPackage ./jsoup { };
   kodkodi = self.callPackage ./kodkodi { };
   nunchaku = self.callPackage ./nunchaku { };
diff --git a/pkgs/by-name/is/isabelleComponents/jortho/default.nix b/pkgs/by-name/is/isabelleComponents/jortho/default.nix
new file mode 100644
index 000000000000..06126998b24c
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/jortho/default.nix
@@ -0,0 +1,46 @@
+{
+  fetchMavenArtifact,
+  scowl,
+  gzip,
+  runCommand,
+  addSettings,
+}:
+
+let
+  jortho_jar = fetchMavenArtifact {
+    groupId = "io.github.geniot";
+    artifactId = "jortho";
+    inherit (jortho_with_dict) version;
+    hash = "sha256-1FO2aGX3dt7Z72mXtUWqkfcHDnzAxPXwBqwUCNn2IUk=";
+  };
+
+  jortho_with_dict =
+    runCommand "jortho-1.0"
+      {
+        pname = "jortho";
+        version = "1.0";
+
+        nativeBuildInputs = [
+          jortho_jar
+          scowl
+          gzip
+        ];
+      }
+      ''
+        mkdir -p $out/share/dict $out/share/java
+        cp ${scowl}/share/dict/waustralian.txt $out/share/dict/en_AU
+        cp ${scowl}/share/dict/wcanadian.txt $out/share/dict/en_CA
+        cp ${scowl}/share/dict/wbritish_s.txt $out/share/dict/en_GB-ise
+        cp ${scowl}/share/dict/wbritish_z.txt $out/share/dict/en_GB-ize
+        cp ${scowl}/share/dict/wamerican.txt $out/share/dict/en_US
+        cat $out/share/dict/{en_AU,en_CA,en_GB-ise,en_GB-ize,en_US} | sort -u > $out/share/dict/en
+        gzip $out/share/dict/{en_AU,en_CA,en_GB-ise,en_GB-ize,en_US,en}
+        install -m644 ${jortho_jar}/share/java/*.jar $out/share/java
+      '';
+in
+addSettings jortho_with_dict (finalAttrs: ''
+  JORTHO_HOME="${finalAttrs.finalPackage}"
+  JORTHO_DICTIONARIES="$JORTHO_HOME/share/dict/en_AU.gz:$JORTHO_HOME/share/dict/en_CA.gz:$JORTHO_HOME/share/dict/en_GB-ise.gz:$JORTHO_HOME/share/dict/en_GB-ize.gz:$JORTHO_HOME/share/dict/en_US.gz"
+
+  classpath "$JORTHO_HOME/share/java/jortho-${finalAttrs.version}.jar"
+'')
