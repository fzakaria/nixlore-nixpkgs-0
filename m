From: "Rasmus Enevoldsen" <rasmus@enev.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] festival: add Catalan voices
Date: Sat, 27 Jun 2026 18:35:59 +0000
Message-ID: <536089.patch.6634786521f9@nixpkgs.nixlore.dev>
In-Reply-To: <536089@nixpkgs.nixlore.dev>
References: <536089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536089/commits/6634786521f98fff3c88f79b9e870c894699675d
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 4.6 Low
---
 pkgs/by-name/fe/festival/voices/default.nix   | 22 ++++++++++
 .../voices/upc_ca_bet_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_bet_hts/default.nix         | 37 +++++++++++++++++
 .../voices/upc_ca_eli_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_eli_hts/default.nix         | 37 +++++++++++++++++
 .../voices/upc_ca_eva_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_eva_hts/default.nix         | 37 +++++++++++++++++
 .../voices/upc_ca_jan_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_jan_hts/default.nix         | 37 +++++++++++++++++
 .../voices/upc_ca_mar_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_mar_hts/default.nix         | 37 +++++++++++++++++
 .../voices/upc_ca_ona_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_ona_hts/default.nix         | 37 +++++++++++++++++
 .../voices/upc_ca_pau_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_pau_hts/default.nix         | 37 +++++++++++++++++
 .../voices/upc_ca_pep_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_pep_hts/default.nix         | 37 +++++++++++++++++
 .../voices/upc_ca_pol_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_pol_hts/default.nix         | 37 +++++++++++++++++
 .../voices/upc_ca_teo_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_teo_hts/default.nix         | 37 +++++++++++++++++
 .../voices/upc_ca_uri_clunits/default.nix     | 37 +++++++++++++++++
 .../voices/upc_ca_uri_hts/default.nix         | 37 +++++++++++++++++
 pkgs/by-name/up/upc_ca_base/package.nix       | 40 +++++++++++++++++++
 24 files changed, 876 insertions(+)
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_bet_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_bet_hts/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_eli_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_eli_hts/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_eva_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_eva_hts/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_jan_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_jan_hts/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_mar_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_mar_hts/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_ona_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_ona_hts/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_pau_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_pau_hts/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_pep_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_pep_hts/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_pol_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_pol_hts/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_teo_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_teo_hts/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_uri_clunits/default.nix
 create mode 100644 pkgs/by-name/fe/festival/voices/upc_ca_uri_hts/default.nix
 create mode 100644 pkgs/by-name/up/upc_ca_base/package.nix

diff --git a/pkgs/by-name/fe/festival/voices/default.nix b/pkgs/by-name/fe/festival/voices/default.nix
index d38d93a06255..d32bf11258d9 100644
--- a/pkgs/by-name/fe/festival/voices/default.nix
+++ b/pkgs/by-name/fe/festival/voices/default.nix
@@ -48,6 +48,28 @@ lib.makeScope newScope (self: {
   en1_mbrola = self.callPackage ./en1_mbrola { };
   kal_diphone = self.callPackage ./kal_diphone { };
   rab_diphone = self.callPackage ./rab_diphone { };
+  upc_ca_bet_clunits = self.callPackage ./upc_ca_bet_clunits { };
+  upc_ca_bet_hts = self.callPackage ./upc_ca_bet_hts { };
+  upc_ca_eli_clunits = self.callPackage ./upc_ca_eli_clunits { };
+  upc_ca_eli_hts = self.callPackage ./upc_ca_eli_hts { };
+  upc_ca_eva_clunits = self.callPackage ./upc_ca_eva_clunits { };
+  upc_ca_eva_hts = self.callPackage ./upc_ca_eva_hts { };
+  upc_ca_jan_clunits = self.callPackage ./upc_ca_jan_clunits { };
+  upc_ca_jan_hts = self.callPackage ./upc_ca_jan_hts { };
+  upc_ca_mar_clunits = self.callPackage ./upc_ca_mar_clunits { };
+  upc_ca_mar_hts = self.callPackage ./upc_ca_mar_hts { };
+  upc_ca_ona_clunits = self.callPackage ./upc_ca_ona_clunits { };
+  upc_ca_ona_hts = self.callPackage ./upc_ca_ona_hts { };
+  upc_ca_pau_clunits = self.callPackage ./upc_ca_pau_clunits { };
+  upc_ca_pau_hts = self.callPackage ./upc_ca_pau_hts { };
+  upc_ca_pep_clunits = self.callPackage ./upc_ca_pep_clunits { };
+  upc_ca_pep_hts = self.callPackage ./upc_ca_pep_hts { };
+  upc_ca_pol_clunits = self.callPackage ./upc_ca_pol_clunits { };
+  upc_ca_pol_hts = self.callPackage ./upc_ca_pol_hts { };
+  upc_ca_teo_clunits = self.callPackage ./upc_ca_teo_clunits { };
+  upc_ca_teo_hts = self.callPackage ./upc_ca_teo_hts { };
+  upc_ca_uri_clunits = self.callPackage ./upc_ca_uri_clunits { };
+  upc_ca_uri_hts = self.callPackage ./upc_ca_uri_hts { };
   us1_mbrola = self.callPackage ./us1_mbrola { };
   us2_mbrola = self.callPackage ./us2_mbrola { };
   us3_mbrola = self.callPackage ./us3_mbrola { };
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_bet_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_bet_clunits/default.nix
new file mode 100644
index 000000000000..0bf7b0e96fa1
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_bet_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-bet-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-UTNbL7FqoTMdRl8MVCdL40x77PzZMHD2nk97oX3Z4Os=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_bet_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_bet_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_bet_hts/default.nix
new file mode 100644
index 000000000000..346e4c9ce72d
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_bet_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-bet-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-nPt8wKMRYeUoKpDtX1XwHyr3FnkdVfVxakQt4V+3Hpc=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_bet_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_eli_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_eli_clunits/default.nix
new file mode 100644
index 000000000000..f5bf1abb733b
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_eli_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-eli-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-Wtcz6L2taZwjXz3zNjIKkVL+iKNNGoXuq1X9TrmpYVM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_eli_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_eli_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_eli_hts/default.nix
new file mode 100644
index 000000000000..13d9b84f0e79
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_eli_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-eli-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-g04p9doi63+gQPuR8aWEo76hSsS8acMqu3A43rXoXJc=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_eli_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_eva_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_eva_clunits/default.nix
new file mode 100644
index 000000000000..1a6267e0f32a
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_eva_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-eva-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-x1XZu1cZCfrzbk/I52QNnBrqP7q2qFwMLcerWsyNXOI=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_eva_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_eva_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_eva_hts/default.nix
new file mode 100644
index 000000000000..3fbad344ccd3
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_eva_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-eva-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-GhaWNn2AgguTSQJbH83rmCpw9MS0OcFk+gLM1t0QKXM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_eva_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_jan_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_jan_clunits/default.nix
new file mode 100644
index 000000000000..c4c8bb45a915
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_jan_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-jan-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-Yqmo6GTZeO0Li5R9lsijtGAPNJ0lG0K7Bvh18+sdvGg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_jan_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_jan_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_jan_hts/default.nix
new file mode 100644
index 000000000000..8f9b532c4354
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_jan_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-jan-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-wmZrXufUt6SvTIbuQgc0MQlXGKOT0irFDEiHC43bCCQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_jan_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_mar_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_mar_clunits/default.nix
new file mode 100644
index 000000000000..986c61d64545
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_mar_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-mar-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-EBbhZex8D4+ClyXTivFTEHoqH4al0Sauqy4dOc8RQEk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_mar_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_mar_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_mar_hts/default.nix
new file mode 100644
index 000000000000..a167ecca0d59
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_mar_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-mar-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-3xniwqKiOH60rXs7qovcQS9trDjTA4YP5l6BzriQ+TY=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_mar_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_ona_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_ona_clunits/default.nix
new file mode 100644
index 000000000000..7dbee576501d
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_ona_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-ona-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-GEzPr94SA9vXocBAw8eorNRfZGMuzhObDUXdJMhT7MM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_ona_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_ona_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_ona_hts/default.nix
new file mode 100644
index 000000000000..6375b7f69d21
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_ona_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-ona-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-lemi04ihD/W4KSqLyiWHmi6zignkW4DiH3Eh3nRxjQM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_ona_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_pau_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_pau_clunits/default.nix
new file mode 100644
index 000000000000..4f974df169ce
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_pau_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-pau-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-su48FUQdcNN3Kr4G6T7y4RWoJVz7pd7czHTWxi4VFnQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_pau_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_pau_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_pau_hts/default.nix
new file mode 100644
index 000000000000..c8e67f11adf5
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_pau_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-pau-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-4ihO0E4iVb0mBCon5oySAcaHFseDPqWwQ21RYIFdutY=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_pau_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_pep_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_pep_clunits/default.nix
new file mode 100644
index 000000000000..36486cef0f65
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_pep_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-pep-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-7Yca6ZpK4IdEBQ9ASqB95+EOnxaNfioUB9PiHSvVyI4=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_pep_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_pep_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_pep_hts/default.nix
new file mode 100644
index 000000000000..a1e0df10d895
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_pep_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-pep-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-5LLfxMgURWzlISJVXctf144cUGc+brYN5TxB3Dbdbho=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_pep_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_pol_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_pol_clunits/default.nix
new file mode 100644
index 000000000000..565d4a4bfd01
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_pol_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-pol-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-uSUSerdRYwV4nqEC0GcSrxE+UZ1U05/Uwgu1+RDwRFA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_pol_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_pol_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_pol_hts/default.nix
new file mode 100644
index 000000000000..b83c5e61c784
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_pol_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-pol-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-LxEWWsshHeuKADpKLBOTlNCDP0Qr+faWJ8h+pZhQk0U=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_pol_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_teo_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_teo_clunits/default.nix
new file mode 100644
index 000000000000..62f58e6cb470
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_teo_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-teo-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-ZOq1CYIqHxglms2rnaiIewqebXVINZs46Kv7vZ9HsgA=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_teo_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_teo_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_teo_hts/default.nix
new file mode 100644
index 000000000000..7e67123035f3
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_teo_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-teo-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-o0CdyQA351Mu6s5TidK+RwJhYxpIPqbJUHCHwm27FTQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_teo_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_uri_clunits/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_uri_clunits/default.nix
new file mode 100644
index 000000000000..c1c5dee8e403
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_uri_clunits/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-uri-clunits";
+  version = "1.2";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-qX6P/eQ3+62m30fBTmD77JE8PrjoN37E1dvyfk3sTgQ=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in doc festival festvox mcep wav; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_uri_clunits";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/fe/festival/voices/upc_ca_uri_hts/default.nix b/pkgs/by-name/fe/festival/voices/upc_ca_uri_hts/default.nix
new file mode 100644
index 000000000000..d7fc4fba4fd5
--- /dev/null
+++ b/pkgs/by-name/fe/festival/voices/upc_ca_uri_hts/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchurl,
+  buildFestivalVoice,
+  upc_ca_base,
+}:
+
+buildFestivalVoice (finalAttrs: {
+  pname = "upc-ca-uri-hts";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download//${finalAttrs.passthru.voiceName}-${finalAttrs.version}.tgz";
+    hash = "sha256-oRnBd9O/j+C35BG9nrzscEDvjigRuUoSVVK/bmRxuZI=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}"
+    for d in festvox hts; do
+      [ -d "$d" ] && cp -r "$d" "$out/lib/voices/catalan/${finalAttrs.passthru.voiceName}/"
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.voiceName = "upc_ca_uri_hts";
+  passthru.extraLibDeps = [ upc_ca_base ];
+
+  meta = with lib; {
+    description = "Festival Catalan voice ${finalAttrs.passthru.voiceName}";
+    homepage = "https://festcat.talp.cat";
+    license = licenses.lgpl2;
+    maintainers = with maintainers; [ WiredMic ];
+  };
+})
diff --git a/pkgs/by-name/up/upc_ca_base/package.nix b/pkgs/by-name/up/upc_ca_base/package.nix
new file mode 100644
index 000000000000..8b1cb12be6c8
--- /dev/null
+++ b/pkgs/by-name/up/upc_ca_base/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "upc_ca_base";
+  version = "3.0.6";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://festcat.talp.cat/download/${finalAttrs.pname}-${finalAttrs.version}.tgz";
+    hash = "sha256-p6ZgakktCEOBPZ6qU1IhlvZ3fa9RMSMGfV4RrLcPSrU=";
+  };
+
+  dontBuild = true;
+  dontConfigure = true;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -r festival/lib $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "upc_ca_base is a depencency for all Festival Catalan voices developed by Festcat";
+    homepage = "https://festcat.talp.cat/";
+    license = with lib.licenses; [
+      lgpl21Only
+      free # festvox
+    ];
+    maintainers = with lib.maintainers; [ WiredMic ];
+  };
+})
