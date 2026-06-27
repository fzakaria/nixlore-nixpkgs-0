From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] festival: add festvox-mbrola voices
Date: Sat, 27 Jun 2026 18:35:58 +0000
Message-ID: <536089.patch.2c2efd4ba39a@nixpkgs.nixlore.dev>
In-Reply-To: <536089@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089/commits/2c2efd4ba39a09282d3e16d8c9101a15157b4ab2
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add MBROLA festival wrapper form festvox

Assisted-by: Claude Sonnet 4.6 Low
---
 pkgs/by-name/fe/festival/voices/default.nix   |  4 ++
 .../fe/festival/voices/en1_mbrola/default.nix | 42 +++++++++++++++++++
 .../fe/festival/voices/us1_mbrola/default.nix | 42 +++++++++++++++++++
 .../fe/festival/voices/us2_mbrola/default.nix | 42 +++++++++++++++++++
 .../fe/festival/voices/us3_mbrola/default.nix | 42 +++++++++++++++++++
 5 files changed, 172 insertions(+)
 create mode 100644 pkgs/by-name/fe/festival/voices/en1_mbrola/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/us1_mbrola/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/us2_mbrola/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/us3_mbrola/default.nix

diff --git a/pkgs/by-name/fe/festival/voices/default.nix b/pkgs/by-name/fe/festival/voices/default.nix
index 6ad64ba86004..d38d93a06255 100644
--- a/pkgs/by-name/fe/festival/voices/default.nix
+++ b/pkgs/by-name/fe/festival/voices/default.nix
@@ -45,7 +45,11 @@ lib.makeScope newScope (self: {
   cmu_us_rxr_cg = self.callPackage ./cmu_us_rxr_cg { };
   cmu_us_slp_cg = self.callPackage ./cmu_us_slp_cg { };
   cmu_us_slt_cg = self.callPackage ./cmu_us_slt_cg { };
+  en1_mbrola = self.callPackage ./en1_mbrola { };
   kal_diphone = self.callPackage ./kal_diphone { };
   rab_diphone = self.callPackage ./rab_diphone { };
+  us1_mbrola = self.callPackage ./us1_mbrola { };
+  us2_mbrola = self.callPackage ./us2_mbrola { };
+  us3_mbrola = self.callPackage ./us3_mbrola { };
   # keep-sorted end
 })
diff --git a/pkgs/by-name/fe/festival/voices/en1_mbrola/default.nix b/pkgs/by-name/fe/festival/voices/en1_mbrola/default.nix
new file mode 100644
index 000000000000..0ac5e74915ce
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/en1_mbrola/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+
+  # Dependencies
+  mbrola-voices,
+  mbrola,
+}:
+buildFestivalVoice (finalAttrs: {
+  mbrolaVoiceName = "en1";
+  pname = "festvox-en1-mbrola";
+  version = "1.95";
+
+  src = fetchurl {
+    url = "https://www.cstr.ed.ac.uk/downloads/festival/${finalAttrs.version}/festvox_${finalAttrs.mbrolaVoiceName}.tar.gz";
+    hash = "sha256-pLtV056u8x62rYuRUDXDEQiyQnEIUS4cMBlB+/j2/7k=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    cp -r lib "$out/lib"
+
+    ln -s "${
+      mbrola-voices.override { languages = [ finalAttrs.mbrolaVoiceName ]; }
+    }/data/${finalAttrs.mbrolaVoiceName}"         "$out/lib/voices/english/${finalAttrs.passthru.voiceName}/${finalAttrs.mbrolaVoiceName}"
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "en1_mbrola";
+  passthru.extraBinDeps = [ mbrola ];
+
+  meta = with lib; {
+    description = "Festival MBROLA English (GB) voice ${finalAttrs.passthru.voiceName}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/us1_mbrola/default.nix b/pkgs/by-name/fe/festival/voices/us1_mbrola/default.nix
new file mode 100644
index 000000000000..86a3b5fa72ce
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/us1_mbrola/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+
+  # Dependencies
+  mbrola-voices,
+  mbrola,
+}:
+buildFestivalVoice (finalAttrs: {
+  mbrolaVoiceName = "us1";
+  pname = "festvox-us1-mbrola";
+  version = "1.95";
+
+  src = fetchurl {
+    url = "https://www.cstr.ed.ac.uk/downloads/festival/${finalAttrs.version}/festvox_${finalAttrs.mbrolaVoiceName}.tar.gz";
+    hash = "sha256-I7MyUThn1unDQNyIinzmeEPlo8A9syjNNpdZhQV8i44=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    cp -r lib "$out/lib"
+
+    ln -s "${
+      mbrola-voices.override { languages = [ finalAttrs.mbrolaVoiceName ]; }
+    }/data/${finalAttrs.mbrolaVoiceName}"         "$out/lib/voices/english/${finalAttrs.passthru.voiceName}/${finalAttrs.mbrolaVoiceName}"
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "us1_mbrola";
+  passthru.extraBinDeps = [ mbrola ];
+
+  meta = with lib; {
+    description = "Festival MBROLA English (US) voice ${finalAttrs.passthru.voiceName}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/us2_mbrola/default.nix b/pkgs/by-name/fe/festival/voices/us2_mbrola/default.nix
new file mode 100644
index 000000000000..681d62534e0e
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/us2_mbrola/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+
+  # Dependencies
+  mbrola-voices,
+  mbrola,
+}:
+buildFestivalVoice (finalAttrs: {
+  mbrolaVoiceName = "us2";
+  pname = "festvox-us2-mbrola";
+  version = "1.95";
+
+  src = fetchurl {
+    url = "https://www.cstr.ed.ac.uk/downloads/festival/${finalAttrs.version}/festvox_${finalAttrs.mbrolaVoiceName}.tar.gz";
+    hash = "sha256-0nrSYhMUTZVoFegEwG5UcxkawSr7RPahAps4QuOjAHw=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    cp -r lib "$out/lib"
+
+    ln -s "${
+      mbrola-voices.override { languages = [ finalAttrs.mbrolaVoiceName ]; }
+    }/data/${finalAttrs.mbrolaVoiceName}"         "$out/lib/voices/english/${finalAttrs.passthru.voiceName}/${finalAttrs.mbrolaVoiceName}"
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "us2_mbrola";
+  passthru.extraBinDeps = [ mbrola ];
+
+  meta = with lib; {
+    description = "Festival MBROLA English (US) voice ${finalAttrs.passthru.voiceName}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/us3_mbrola/default.nix b/pkgs/by-name/fe/festival/voices/us3_mbrola/default.nix
new file mode 100644
index 000000000000..7574287d1111
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/us3_mbrola/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+
+  # Dependencies
+  mbrola-voices,
+  mbrola,
+}:
+buildFestivalVoice (finalAttrs: {
+  mbrolaVoiceName = "us3";
+  pname = "festvox-us3-mbrola";
+  version = "1.95";
+
+  src = fetchurl {
+    url = "https://www.cstr.ed.ac.uk/downloads/festival/${finalAttrs.version}/festvox_${finalAttrs.mbrolaVoiceName}.tar.gz";
+    hash = "sha256-r5yk0YMuGXGqblL2o/+Pcpv5cMe+4d5+isBhHKAYcbg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out"
+    cp -r lib "$out/lib"
+
+    ln -s "${
+      mbrola-voices.override { languages = [ finalAttrs.mbrolaVoiceName ]; }
+    }/data/${finalAttrs.mbrolaVoiceName}"         "$out/lib/voices/english/${finalAttrs.passthru.voiceName}/${finalAttrs.mbrolaVoiceName}"
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "us3_mbrola";
+  passthru.extraBinDeps = [ mbrola ];
+
+  meta = with lib; {
+    description = "Festival MBROLA English (US) voice ${finalAttrs.passthru.voiceName}";
+    homepage = "http://festvox.org/";
+    license = licenses.free;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
