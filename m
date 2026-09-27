From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/62] isabelleComponents.javamail: init at 20251022
Date: Sun, 27 Sep 2026 12:05:30 +0000
Message-ID: <567461.patch.d43f45fa1df2@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/d43f45fa1df2e770a41f4b5ea31976557ea1162f
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  5 +-
 .../is/isabelleComponents/components.nix      |  1 +
 .../isabelleComponents/javamail/default.nix   | 79 +++++++++++++++++++
 3 files changed, 84 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/javamail/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 9147210ba00a..f6fde573040a 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.eptcs
     isabelleComponents.find_facts_web
     isabelleComponents.foiltex
+    isabelleComponents.javamail
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -123,6 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/foiltex-${isabelleComponents.foiltex.version}' '${isabelleComponents.foiltex.settings}' \
       --replace-fail 'contrib/gnu-utils-20211030' '${isabelleComponents.gnu-utils}' \
       --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
+      --replace-fail 'contrib/javamail-${isabelleComponents.javamail.version}' '${isabelleComponents.javamail.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
@@ -142,7 +144,8 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/vampire-4.8 contrib/verit-2021.06.2-rmx-3 contrib/vscodium-* \
            contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409 \
            contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0 \
-           contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030
+           contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
+           contrib/javamail-20251022
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index c145d3bd2432..9c23ac8021e0 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -18,6 +18,7 @@ lib.makeScope newScope (self: {
   foiltex = self.callPackage ./foiltex { };
   gnu-utils = self.callPackage ./gnu-utils { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
+  javamail = self.callPackage ./javamail { };
   jdk = self.callPackage ./jdk { };
   kodkodi = self.callPackage ./kodkodi { };
   nunchaku = self.callPackage ./nunchaku { };
diff --git a/pkgs/by-name/is/isabelleComponents/javamail/default.nix b/pkgs/by-name/is/isabelleComponents/javamail/default.nix
new file mode 100644
index 000000000000..4d185093fd87
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/javamail/default.nix
@@ -0,0 +1,79 @@
+{
+  stdenvNoCC,
+  fetchMavenArtifact,
+  writeTextFile,
+  lib,
+}:
+
+let
+  jars = [
+    {
+      groupId = "org.eclipse.angus";
+      artifactId = "angus-activation";
+      version = "2.0.3";
+      hash = "sha256-pr01xTjPkP/5Qa1iWMQMCPygtcnD9TbGVxFPJ84FJ6c=";
+    }
+    {
+      groupId = "org.eclipse.angus";
+      artifactId = "angus-mail";
+      version = "2.0.5";
+      hash = "sha256-tNjDDTX0Vd72x6Bf5ZWh5i6iuAysPv7B6cz0EYsjFoo=";
+    }
+    {
+      groupId = "jakarta.mail";
+      artifactId = "jakarta.mail-api";
+      version = "2.1.5";
+      hash = "sha256-qkk3U6y3qMRbqPTJzxIwp04gI3BW3Vtci8hsWD6M+g4=";
+    }
+    {
+      groupId = "jakarta.activation";
+      artifactId = "jakarta.activation-api";
+      version = "2.1.4";
+      hash = "sha256-ydtSEAzmyKrJXMOQdflXINLlYbEfgFG4HBIa1O/9cAQ=";
+    }
+  ];
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "javamail";
+  version = "20251022";
+
+  srcs = map fetchMavenArtifact jars;
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/java
+    cp */share/java/*.jar $out/share/java
+
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "javamail-settings";
+    text = ''
+      JAVAMAIL_HOME="${finalAttrs.finalPackage}"
+    ''
+    + lib.concatLines (
+      map (src: "classpath \"$JAVAMAIL_HOME/share/java/${src.artifactId}-${src.version}.jar\"") jars
+    );
+    destination = "/etc/settings";
+  };
+
+  meta = {
+    description = "Various javamail jars";
+    homepage = "https://isabelle.in.tum.de/";
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    license = lib.licenses.AND [
+      # angus-activation and jakarta.activation-api license
+      lib.licenses.bsd3
+      # angus-mail and jakarta.mail-api license
+      (lib.licenses.OR [
+        (lib.licenses.WITH lib.licenses.gpl2Only lib.licenses.classpathException20)
+        lib.licenses.epl20
+      ])
+    ];
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    platforms = lib.platforms.all;
+  };
+})
