From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] festival: add Czech voice
Date: Sat, 27 Jun 2026 18:36:00 +0000
Message-ID: <536089.patch.0badd904a23b@nixpkgs.nixlore.dev>
In-Reply-To: <536089@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089/commits/0badd904a23b3cbf5aea543017e7daefeb7c4035
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add MBROLA festival wrapper from freebsoft.org

Assisted-by: Claude Sonnet 4.6 Low
---
 pkgs/by-name/fe/festival-czech/package.nix    | 62 +++++++++++++++++++
 .../voices/czech_mbrola_cz2/default.nix       | 52 ++++++++++++++++
 pkgs/by-name/fe/festival/voices/default.nix   |  1 +
 3 files changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/fe/festival-czech/package.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/czech_mbrola_cz2/default.nix

diff --git a/pkgs/by-name/fe/festival-czech/package.nix b/pkgs/by-name/fe/festival-czech/package.nix
new file mode 100644
index 000000000000..2db002be1834
--- /dev/null
+++ b/pkgs/by-name/fe/festival-czech/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  festival,
+  runCommand,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "festival-czech";
+  version = "0.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    repo = "festival-czech";
+    owner = "brailcom";
+    rev = "98a98ac63d74d2fd2b980110509639245f3fcb52";
+    hash = "sha256-zi06+R+AHbYAFktfYuopgxErknYyvEFcFV4LJefp0cc=";
+  };
+
+  dontConfigure = true;
+  dontFixup = true;
+
+  buildInputs = [ festival ];
+
+  preBuild = ''
+    substituteInPlace Makefile \
+      --replace-fail 'festival --batch' '${festival}/bin/festival --batch'
+  '';
+
+  makeFlags = [ ];
+
+  buildFlags = [ "all" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp *.scm *.out $out/lib
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/lib/czech.scm \
+      --replace-fail \
+        '(defvar czech-lexicon-file "czech-lexicon.out")' \
+        '(defvar czech-lexicon-file "${placeholder "out"}/lib/czech-lexicon.out")'
+  '';
+
+  passthru.tests.stub = runCommand "stub-test" ''
+    mkdir $out
+  '';
+
+  meta = {
+    description = "festival-czech is a depencency for all Festival Czech voices";
+    homepage = "https://freebsoft.org/festival-czech";
+    license = with lib.licenses; [ lgpl21Only ];
+    maintainers = with lib.maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/czech_mbrola_cz2/default.nix b/pkgs/by-name/fe/festival/voices/czech_mbrola_cz2/default.nix
new file mode 100644
index 000000000000..19005c5b7d4f
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/czech_mbrola_cz2/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+
+  # Dependencies
+  mbrola-voices,
+  mbrola,
+  festival-czech,
+}:
+buildFestivalVoice (finalAttrs: {
+  mbrolaVoiceName = "cz2";
+  pname = "festival-cz2";
+  version = "${mbrola-voices.version}";
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+        runHook preInstall
+
+        mkdir -p "$out/lib"
+        cp ${festival-czech}/lib/czech-mbrola.scm $out/lib/czech-mbrola.scm
+
+        substituteInPlace $out/lib/czech-mbrola.scm       --replace-fail         '(defvar czech-mbrola_database nil)'         "(defvar czech-mbrola_database \"${
+          mbrola-voices.override { languages = [ "cz2" ]; }
+        }/data/cz2/cz2\")"
+
+        mkdir -p "$out/lib/voices/czech/czech_mbrola_cz2/festvox"
+        cat > "$out/lib/voices/czech/czech_mbrola_cz2/festvox/czech_mbrola_cz2.scm" << 'VOICESCM'
+    (proclaim_voice
+     '${finalAttrs.passthru.voiceName}
+     '((language czech)
+       (gender male)
+       (description "Czech voice provided by the Mbrola cz2 database.")))
+    VOICESCM
+
+        runHook postInstall
+  '';
+
+  passthru.voiceName = "czech_mbrola_cz2";
+  passthru.extraBinDeps = [ mbrola ];
+  passthru.extraLibDeps = [ festival-czech ];
+  passthru.siteInit = "(require 'czech-mbrola)";
+
+  meta = with lib; {
+    description = "Festival MBROLA Czech voice ${finalAttrs.passthru.voiceName}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/default.nix b/pkgs/by-name/fe/festival/voices/default.nix
index d32bf11258d9..f3c79bf8dc62 100644
--- a/pkgs/by-name/fe/festival/voices/default.nix
+++ b/pkgs/by-name/fe/festival/voices/default.nix
@@ -45,6 +45,7 @@ lib.makeScope newScope (self: {
   cmu_us_rxr_cg = self.callPackage ./cmu_us_rxr_cg { };
   cmu_us_slp_cg = self.callPackage ./cmu_us_slp_cg { };
   cmu_us_slt_cg = self.callPackage ./cmu_us_slt_cg { };
+  czech_mbrola_cz2 = self.callPackage ./czech_mbrola_cz2 { };
   en1_mbrola = self.callPackage ./en1_mbrola { };
   kal_diphone = self.callPackage ./kal_diphone { };
   rab_diphone = self.callPackage ./rab_diphone { };
