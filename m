From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/62] isabelleComponents.fonts: init at 20241227
Date: Sun, 27 Sep 2026 12:05:33 +0000
Message-ID: <567461.patch.78024fb22341@nixpkgs.nixlore.dev>
In-Reply-To: <567461@nixpkgs.nixlore.dev>
References: <567461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567461/commits/78024fb22341a4608fdd54b4f57b32f85925ac13
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isabelle/package.nix          |  5 +-
 .../is/isabelleComponents/components.nix      |  1 +
 .../is/isabelleComponents/fonts/default.nix   | 85 +++++++++++++++++++
 3 files changed, 90 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelleComponents/fonts/default.nix

diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index f640b334565a..ef1f144ce5e8 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     isabelleComponents.javamail
     isabelleComponents.jedit
     isabelleComponents.jfreechart
+    isabelleComponents.fonts
   ]
   ++ lib.optionals z3Available [
     isabelleComponents.z3
@@ -126,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'contrib/foiltex-${isabelleComponents.foiltex.version}' '${isabelleComponents.foiltex.settings}' \
       --replace-fail 'contrib/gnu-utils-20211030' '${isabelleComponents.gnu-utils}' \
       --replace-fail 'contrib/isabelle_setup-20250613' '${isabelleComponents.setup.settings}' \
+      --replace-fail 'contrib/isabelle_fonts-20241227' '${isabelleComponents.fonts.settings}' \
       --replace-fail 'contrib/javamail-${isabelleComponents.javamail.version}' '${isabelleComponents.javamail.settings}' \
       --replace-fail 'contrib/jdk-21.0.9' '${isabelleComponents.jdk.settings}' \
       --replace-fail 'contrib/jedit-${isabelleComponents.jedit.version}' '${isabelleComponents.jedit.settings}' \
@@ -149,7 +151,8 @@ stdenv.mkDerivation (finalAttrs: {
            contrib/z3-4.4.0pre-4 contrib/zipperposition-2.1-1 contrib/bib2xhtml-20190409 \
            contrib/easychair-3.5 contrib/elm-0.19.1 contrib/eptcs-1.7.0 \
            contrib/find_facts_web-20251022 contrib/foiltex-2.1.4b contrib/gnu-utils-20211030 \
-           contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3
+           contrib/javamail-20251022 contrib/jedit-20251128 contrib/jfreechart-1.5.3 \
+           contrib/isabelle_fonts-20241227
 
     substituteInPlace lib/Tools/env \
       --replace-fail /usr/bin/env ${coreutils}/bin/env
diff --git a/pkgs/by-name/is/isabelleComponents/components.nix b/pkgs/by-name/is/isabelleComponents/components.nix
index 424ccae00e29..102e412549c4 100644
--- a/pkgs/by-name/is/isabelleComponents/components.nix
+++ b/pkgs/by-name/is/isabelleComponents/components.nix
@@ -16,6 +16,7 @@ lib.makeScope newScope (self: {
   find_facts_web = self.callPackage ./find_facts_web { };
   flatlaf = self.callPackage ./flatlaf { };
   foiltex = self.callPackage ./foiltex { };
+  fonts = self.callPackage ./fonts { };
   gnu-utils = self.callPackage ./gnu-utils { };
   isabelle-linter = self.callPackage ./isabelle-linter { };
   javamail = self.callPackage ./javamail { };
diff --git a/pkgs/by-name/is/isabelleComponents/fonts/default.nix b/pkgs/by-name/is/isabelleComponents/fonts/default.nix
new file mode 100644
index 000000000000..7c24b6f1826f
--- /dev/null
+++ b/pkgs/by-name/is/isabelleComponents/fonts/default.nix
@@ -0,0 +1,85 @@
+{
+  stdenvNoCC,
+  installFonts,
+  gnugrep,
+  writeTextFile,
+  lib,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "isabelle-fonts";
+  version = "20241227";
+
+  src = fetchurl {
+    url = "https://isabelle.in.tum.de/components/isabelle_fonts-${finalAttrs.version}.tar.gz";
+    hash = "sha256-76q3MhOhpvN54yO6XUpV4t4Q/TPhJK8rtGneg+puIXc=";
+  };
+
+  dontInstallFonts = true;
+
+  nativeBuildInputs = [
+    installFonts
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    pushd ttf
+    installFont ttf "$out/share/fonts/truetype"
+    popd
+
+    pushd ttf-hinted
+    installFont ttf "$out/share/fonts/truetype/hinted"
+    popd
+
+    runHook postInstall
+  '';
+
+  passthru.settings = writeTextFile {
+    name = "isabelle-fonts-settings";
+    text = ''
+      if ${lib.getExe' gnugrep "grep"} "isabelle_fonts_hinted.*=.*false" "$ISABELLE_HOME_USER/etc/preferences" >/dev/null 2>/dev/null
+      then
+        isabelle_fonts \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSansMono.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSansMono-Bold.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSansMono-Oblique.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSansMono-BoldOblique.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSans.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSans-Bold.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSans-Oblique.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSans-BoldOblique.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSerif.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSerif-Bold.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSerif-Italic.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/IsabelleDejaVuSerif-BoldItalic.ttf"
+      else
+        isabelle_fonts \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSansMono.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSansMono-Bold.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSansMono-Oblique.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSansMono-BoldOblique.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSans.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSans-Bold.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSans-Oblique.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSans-BoldOblique.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSerif.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSerif-Bold.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSerif-Italic.ttf" \
+          "${finalAttrs.finalPackage}/share/fonts/truetype/hinted/IsabelleDejaVuSerif-BoldItalic.ttf"
+      fi
+
+      isabelle_fonts_hidden "${finalAttrs.finalPackage}/share/fonts/truetype/Vacuous.ttf"
+    '';
+    destination = "/etc/settings";
+  };
+
+  meta = {
+    description = "DejaVu font with extra symbols for Isabelle";
+    homepage = "https://isabelle.in.tum.de/";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    platforms = lib.platforms.all;
+  };
+})
