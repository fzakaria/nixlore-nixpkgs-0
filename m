From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/62] isabelleComponents.jsoup: init at 1.21.2
Date: Sun, 27 Sep 2026 12:05:34 +0000
Message-ID: <567461.patch.c5b9b850d11e@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/c5b9b850d11effb71a7809fac9bc306dfff9e932
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  4 ++-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/jsoup/default.nix   | 34 +++++++++++++++++++
 3 files changed, 38 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/jsoup/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index ef1f144ce5e8..095baf56067a 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -80,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.jedit
     isabelleComponents.jfreechart
     isabelleComponents.fonts
+    isabelleComponents.jsoup
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -132,6 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/jedit-${isabelleComponents.jedit.version}' '${isabelleComponents.jedit.settings}' \
       --replace-fail 'contrib/jfreechart-${isabelleComponents.jfreechart.version}' '${isabelleComponents.jfreechart.settings}' \
+      --replace-fail 'contrib/jsoup-${isabelleComponents.jsoup.version}' '${isabelleComponents.jsoup.settings}' \
       --replace-fail 'contrib/kodkodi-${isabelleComponents.kodkodi.version}' '${isabelleComponents.kodkodi.settings}' \
       --replace-fail 'contrib/nunchaku-0.5' '${isabelleComponents.nunchaku.settings}' \
       --replace-fail 'contrib/polyml-5.9.2-2' '${isabelleComponents.polyml.settings}' \
@@ -152,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0 \
            contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
            contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
-           contrib/isabelle_fonts-20241227
+           contrib/isabelle_fonts-20241227 contrib/jsoup-1.21.2
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 102e412549c4..0f3200318a6b 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -23,6 +23,7 @@ lib.makeScope newScope (self: {
   jdk = self.callPackage ./jdk { };
   jedit = self.callPackage ./jedit { };
   jfreechart = self.callPackage ./jfreechart { };
+  jsoup = self.callPackage ./jsoup { };
   kodkodi = self.callPackage ./kodkodi { };
   nunchaku = self.callPackage ./nunchaku { };
   polyml = self.callPackage ./polyml { };
diff --git a/pkgs/by-name/is/isabelleComponents/jsoup/default.nix b/pkgs/by-name/is/isabelleComponents/jsoup/default.nix
new file mode 100644
index 000000000000..d70da042e4ee
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/jsoup/default.nix
@@ -0,0 +1,34 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  writeTextFile,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jsoup";
+  version = "1.21.2";
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/jsoup-${finalAttrs.version}.tar.gz";
+    hash = "sha256-53uE8jy0lWHtYKgK4hcmYiU8AMUwxyZf1kxuoi09Zqg=";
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
+    name = "jsoup-settings";
+    text = ''
+      ISABELLE_JSOUP_HOME="${finalAttrs.finalPackage}"
+
+      classpath "$ISABELLE_JSOUP_HOME/lib/jsoup-1.21.2.jar"
+    '';
+    destination = "/etc/settings";
+  };
+})
