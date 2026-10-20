From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/applications/*: convert all sha256 to hash in all fetchers
Date: Tue, 20 Oct 2026 09:14:39 +0000
Message-ID: <576309.patch.6ee1a38f57e3@nixpkgs.nixlore.dev>
In-Reply-To: <576309@nixpkgs.nixlore.dev>
References: <576309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576309/commits/6ee1a38f57e3bddf98180dcfafafb23c70dada83
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/bitwig-studio/bitwig-studio4.nix    |  2 +-
 .../audio/deadbeef/plugins/headerbar-gtk3.nix |  2 +-
 .../audio/deadbeef/plugins/lyricbar.nix       |  2 +-
 .../deadbeef/plugins/musical-spectrum.nix     |  2 +-
 .../audio/deadbeef/plugins/statusnotifier.nix |  2 +-
 .../CharacterCompressor/default.nix           |  2 +-
 .../audio/magnetophonDSP/CompBus/default.nix  |  2 +-
 .../ConstantDetuneChorus/default.nix          |  2 +-
 .../magnetophonDSP/LazyLimiter/default.nix    |  2 +-
 .../magnetophonDSP/MBdistortion/default.nix   |  4 +-
 .../magnetophonDSP/RhythmDelay/default.nix    |  2 +-
 .../magnetophonDSP/VoiceOfFaust/default.nix   |  2 +-
 .../faustCompressors/default.nix              |  2 +-
 .../magnetophonDSP/pluginUtils/default.nix    |  2 +-
 .../magnetophonDSP/shelfMultiBand/default.nix |  2 +-
 pkgs/applications/audio/midas/deps.nix        | 88 +++++++++----------
 pkgs/applications/audio/mopidy/moped.nix      |  2 +-
 .../audio/mopidy/musicbox-webclient.nix       |  2 +-
 pkgs/applications/audio/mopidy/scrobbler.nix  |  2 +-
 pkgs/applications/audio/mopidy/somafm.nix     |  2 +-
 pkgs/applications/audio/mopidy/soundcloud.nix |  2 +-
 pkgs/applications/audio/mopidy/subidy.nix     |  2 +-
 pkgs/applications/audio/mopidy/tunein.nix     |  2 +-
 pkgs/applications/editors/eclipse/plugins.nix | 52 +++++------
 .../jupyter-kernels/clojupyter/default.nix    |  2 +-
 .../editors/jupyter-kernels/octave/kernel.nix |  2 +-
 .../jupyter-kernels/wolfram/kernel.nix        |  2 +-
 pkgs/applications/editors/vim/default.nix     |  2 +-
 .../vim-markdown-composer/default.nix         |  2 +-
 .../editors/vim/plugins/overrides.nix         | 10 +--
 .../editors/vscode/extensions/default.nix     |  2 +-
 .../emulators/kega-fusion/default.nix         |  4 +-
 .../graphics/gimp/plugins/default.nix         |  2 +-
 .../graphics/inkscape/default.nix             |  2 +-
 .../extensions/silhouette/default.nix         |  2 +-
 .../inkscape/extensions/textext/default.nix   |  2 +-
 pkgs/applications/graphics/sane/drivers.nix   |  2 +-
 pkgs/applications/graphics/sane/frontends.nix |  2 +-
 .../graphics/tesseract/tesseract5.nix         |  2 +-
 .../graphics/unigine-sanctuary/default.nix    |  2 +-
 .../graphics/unigine-tropics/default.nix      |  2 +-
 pkgs/applications/misc/ape/default.nix        |  2 +-
 pkgs/applications/misc/electrum/grs.nix       |  2 +-
 pkgs/applications/misc/electrum/ltc.nix       |  2 +-
 pkgs/applications/misc/ikiwiki/default.nix    |  4 +-
 pkgs/applications/misc/orpie/default.nix      |  2 +-
 pkgs/applications/misc/redshift/default.nix   |  2 +-
 pkgs/applications/misc/sweethome3d/linux.nix  |  4 +-
 pkgs/applications/misc/xpdf/libxpdf.nix       | 12 +--
 .../cluster/helm/plugins/helm-git.nix         |  2 +-
 .../instant-messengers/bitlbee/default.nix    |  4 +-
 .../instant-messengers/franz/default.nix      |  2 +-
 .../linphone/bc-soci/default.nix              |  2 +-
 .../instant-messengers/pidgin/default.nix     |  2 +-
 .../pidgin/pidgin-plugins/carbons/default.nix |  2 +-
 .../pidgin/pidgin-plugins/otr/default.nix     |  2 +-
 .../pidgin-plugins/pidgin-latex/default.nix   |  2 +-
 .../pidgin-plugins/pidgin-osd/default.nix     |  2 +-
 .../pidgin-xmpp-receipts/default.nix          |  2 +-
 .../pidgin-plugins/purple-discord/default.nix |  2 +-
 .../purple-googlechat/default.nix             |  2 +-
 .../pidgin-plugins/purple-slack/default.nix   |  2 +-
 .../pidgin/pidgin-plugins/sipe/default.nix    |  6 +-
 .../pidgin-plugins/window-merge/default.nix   |  2 +-
 .../mailreaders/notmuch/default.nix           |  2 +-
 .../office/activitywatch/default.nix          |  2 +-
 .../office/beancount/bean-add.nix             |  2 +-
 .../office/beancount/beancount-ing-diba.nix   |  2 +-
 .../office/beancount/beancount_share.nix      |  2 +-
 .../office/libreoffice/src-stable/help.nix    |  2 +-
 .../office/libreoffice/src-stable/main.nix    |  2 +-
 .../libreoffice/src-stable/translations.nix   |  2 +-
 .../science/electronics/bitscope/packages.nix | 16 ++--
 .../science/logic/ekrhyper/default.nix        |  2 +-
 .../science/logic/leo2/default.nix            |  4 +-
 .../science/logic/tlaplus/tlaps.nix           |  2 +-
 .../machine-learning/openbugs/default.nix     |  2 +-
 .../science/math/glsurf/default.nix           |  2 +-
 .../video/vdr/epgsearch/default.nix           |  2 +-
 pkgs/applications/video/vdr/plugins.nix       |  4 +-
 .../video/vdr/softhddevice/default.nix        |  2 +-
 .../video/vdr/streamdev/default.nix           |  2 +-
 .../video/vdr/xineliboutput/default.nix       |  2 +-
 .../guest-additions-iso/default.nix           |  2 +-
 .../window-managers/2bwm/default.nix          |  2 +-
 85 files changed, 178 insertions(+), 178 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
index 72dceba2484d..32ba9d2fbe11 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://downloads.bitwig.com/stable/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.deb";
-    sha256 = "sha256-gtQ1mhXk0AqGidZk5TCzSR58pD1JJoELMBmELtqyb4U=";
+    hash = "sha256-gtQ1mhXk0AqGidZk5TCzSR58pD1JJoELMBmELtqyb4U=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/audio/deadbeef/plugins/headerbar-gtk3.nix b/pkgs/applications/audio/deadbeef/plugins/headerbar-gtk3.nix
index e3b474a345a4..f9ccc75e2742 100644
--- a/pkgs/applications/audio/deadbeef/plugins/headerbar-gtk3.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/headerbar-gtk3.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "saivert";
     repo = "ddb_misc_headerbar_GTK3";
     rev = "v${finalAttrs.version}";
-    sha256 = "1v1schvnps7ypjqgcbqi74a45w8r2gbhrawz7filym22h1qr9wn0";
+    hash = "sha256-wPKUcYBCVE+jO5+rDNcTGfFCFDkRL/awvP7oazdkOuw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix b/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
index 68c70ccc5632..511501bf9239 100644
--- a/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
     owner = "C0rn3j";
     repo = "deadbeef-lyricbar";
     rev = "8f99b92ef827c451c43fc7dff38ae4f15c355e8e";
-    sha256 = "108hx5530f4xm8p9m2bk79nq7jkhcj39ad3vmxb2y6h6l2zv5kwl";
+    hash = "sha256-lM+yv6AGGi9Wr3s0lYZkcMqDbTpziZouqp04MErpEIE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
index eac2c211ad69..d64955c6ac1d 100644
--- a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
     owner = "cboxdoerfer";
     repo = "ddb_musical_spectrum";
     rev = "a97fd4e1168509911ab43ba32d815b5489000a06";
-    sha256 = "0p33wyqi27y0q1mvjv5nn6l3vvqlg6b8yd6k2l07bax670bl0q3g";
+    hash = "sha256-b2BAFzimq3UAFdM0j5Z5FO89qLG2bLlrwMAfEbHnY1w=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix b/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
index 3f7479882c59..d68f1db74d35 100644
--- a/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "vovochka404";
     repo = "deadbeef-statusnotifier-plugin";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-pDiQn+iHSTNWTO01j/fbEq3P374TMmnUiC5/Jn2hwBI=";
+    hash = "sha256-pDiQn+iHSTNWTO01j/fbEq3P374TMmnUiC5/Jn2hwBI=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/audio/magnetophonDSP/CharacterCompressor/default.nix b/pkgs/applications/audio/magnetophonDSP/CharacterCompressor/default.nix
index f16d8d192ab1..5150011ff461 100644
--- a/pkgs/applications/audio/magnetophonDSP/CharacterCompressor/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/CharacterCompressor/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "magnetophon";
     repo = "CharacterCompressor";
     rev = "V${finalAttrs.version}";
-    sha256 = "1h0bhjhx023476gbijq842b6f8z71zcyn4c9mddwyb18w9cdamp5";
+    hash = "sha256-5VbVWOIoLM9bq4kR69kP5yNnliAIy7ieOWQI0KGEC8A=";
   };
 
   buildInputs = [
diff --git a/pkgs/applications/audio/magnetophonDSP/CompBus/default.nix b/pkgs/applications/audio/magnetophonDSP/CompBus/default.nix
index 0d66e1e0cedd..6e04d5f40f32 100644
--- a/pkgs/applications/audio/magnetophonDSP/CompBus/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/CompBus/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "magnetophon";
     repo = "CompBus";
     rev = "V${finalAttrs.version}";
-    sha256 = "0yhj680zgk4dn4fi8j3apm72f3z2mjk12amf2a7p0lwn9iyh4a2z";
+    hash = "sha256-XygCfUyWU3CPEq4qEaas4g8nTr1qSBQdsY3M9wEyEno=";
   };
 
   buildInputs = [
diff --git a/pkgs/applications/audio/magnetophonDSP/ConstantDetuneChorus/default.nix b/pkgs/applications/audio/magnetophonDSP/ConstantDetuneChorus/default.nix
index 65bfa3aaae0d..a57bee053a09 100644
--- a/pkgs/applications/audio/magnetophonDSP/ConstantDetuneChorus/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/ConstantDetuneChorus/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "magnetophon";
     repo = "constant-detune-chorus";
     rev = "V${finalAttrs.version}";
-    sha256 = "1sipmc25fr7w7xqx1r0y6i2zwfkgszzwvhk1v15mnsb3cqvk8ybn";
+    hash = "sha256-dnk0N2ZjaVtL2GHCzf/Xbzr+RTQe5NBxP/xkVwSrN+o=";
   };
 
   buildInputs = [
diff --git a/pkgs/applications/audio/magnetophonDSP/LazyLimiter/default.nix b/pkgs/applications/audio/magnetophonDSP/LazyLimiter/default.nix
index b34338cf0047..8cf33d6f78f6 100644
--- a/pkgs/applications/audio/magnetophonDSP/LazyLimiter/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/LazyLimiter/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "magnetophon";
     repo = "LazyLimiter";
     rev = "V${finalAttrs.version}";
-    sha256 = "10xdydwmsnkx8hzsm74pa546yahp29wifydbc48yywv3sfj5anm7";
+    hash = "sha256-p1pVpNNjc+8RYat5F3kSFypvSFGXnKo/RH1aXXnzrYM=";
   };
 
   buildInputs = [
diff --git a/pkgs/applications/audio/magnetophonDSP/MBdistortion/default.nix b/pkgs/applications/audio/magnetophonDSP/MBdistortion/default.nix
index 39c3335480d9..93be9adf592e 100644
--- a/pkgs/applications/audio/magnetophonDSP/MBdistortion/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/MBdistortion/default.nix
@@ -14,13 +14,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "magnetophon";
     repo = "MBdistortion";
     rev = "V${finalAttrs.version}";
-    sha256 = "0mdzaqmxzgspfgx9w1hdip18y17hwpdcgjyq1rrfm843vkascwip";
+    hash = "sha256-N3Km1dyDoOpyDtjLx9rl8ASPwo0NBp76c1e/3ytWv1U=";
   };
 
   patches = [
     (fetchpatch {
       url = "https://github.com/magnetophon/MBdistortion/commit/10e35084b88c559f1b63760cf40fd5ef5a6745a5.patch";
-      sha256 = "0hwjl3rzvn3id0sr0qs8f37jdmr915mdan8miaf78ra0ir3wnk76";
+      hash = "sha256-5kzLR45AZXScihVZ1WoJKdcmz3BIY5A1aHHY/fOgkkM=";
     })
   ];
 
diff --git a/pkgs/applications/audio/magnetophonDSP/RhythmDelay/default.nix b/pkgs/applications/audio/magnetophonDSP/RhythmDelay/default.nix
index 7f0df8582b3f..5a11786c7657 100644
--- a/pkgs/applications/audio/magnetophonDSP/RhythmDelay/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/RhythmDelay/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "magnetophon";
     repo = "RhythmDelay";
     rev = "V${finalAttrs.version}";
-    sha256 = "1j0bjl9agz43dcrcrbiqd7fv7xsxgd65s4ahhv5pvcr729y0fxg4";
+    hash = "sha256-5HUHfBIns33LhlARXUx7Xfez3Wk4rswya4P8pxKVC8g=";
   };
 
   buildInputs = [
diff --git a/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix b/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
index f03a0480d0ec..230a8e197046 100644
--- a/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "magnetophon";
     repo = "VoiceOfFaust";
     tag = "V${finalAttrs.version}";
-    sha256 = "sha256-wsc4yzytK2hPVBQwMhdhjnH1pDtpkNCFJnItyzszEs0=";
+    hash = "sha256-wsc4yzytK2hPVBQwMhdhjnH1pDtpkNCFJnItyzszEs0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/audio/magnetophonDSP/faustCompressors/default.nix b/pkgs/applications/audio/magnetophonDSP/faustCompressors/default.nix
index d9c127eae4a3..5b68052899c7 100644
--- a/pkgs/applications/audio/magnetophonDSP/faustCompressors/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/faustCompressors/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "magnetophon";
     repo = "faustCompressors";
     rev = "v${finalAttrs.version}";
-    sha256 = "144f6g17q4m50kxzdncsfzdyycdfprnpwdaxcwgxj4jky1xsha1d";
+    hash = "sha256-LSioe/BTEtkfZ101fm2+rjHv23ea2fb7BKUSfMIzjpA=";
   };
 
   buildInputs = [
diff --git a/pkgs/applications/audio/magnetophonDSP/pluginUtils/default.nix b/pkgs/applications/audio/magnetophonDSP/pluginUtils/default.nix
index a70eacd6ea4d..dd927073dfe5 100644
--- a/pkgs/applications/audio/magnetophonDSP/pluginUtils/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/pluginUtils/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "magnetophon";
     repo = "pluginUtils";
     rev = "V${finalAttrs.version}";
-    sha256 = "1hnr5sp7k6ypf4ks61lnyqx44dkv35yllf3a3xcbrw7yqzagwr1c";
+    hash = "sha256-LGT+1Mf+8LxYH2o4Sn0ZezZCOvaWBqMncdebea4u2cI=";
   };
 
   buildInputs = [
diff --git a/pkgs/applications/audio/magnetophonDSP/shelfMultiBand/default.nix b/pkgs/applications/audio/magnetophonDSP/shelfMultiBand/default.nix
index ab908bd90a55..09c8939e4f54 100644
--- a/pkgs/applications/audio/magnetophonDSP/shelfMultiBand/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/shelfMultiBand/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "magnetophon";
     repo = "shelfMultiBand";
     rev = "V${finalAttrs.version}";
-    sha256 = "1b1h4z5fs2xm7wvw11p9wnd0bxs3m88124f5phh0gwvpsdrd0im5";
+    hash = "sha256-pUbQctN38wcgvMURERCqQ/cFmuXphsA3P7UL7conMKw=";
   };
 
   buildInputs = [
diff --git a/pkgs/applications/audio/midas/deps.nix b/pkgs/applications/audio/midas/deps.nix
index 684b48f4a182..83202bcfccaf 100644
--- a/pkgs/applications/audio/midas/deps.nix
+++ b/pkgs/applications/audio/midas/deps.nix
@@ -9,7 +9,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/g/gcc-12/gcc-12-base_12.2.0-14_amd64.deb";
-      sha256 = "1a03df5a57833d65b5bb08cfa19d50e76f29088dc9e64fb934af42d9023a0807";
+      hash = "sha256-GgPfWleDPWW1uwjPoZ1Q528pCI3J5k+5NK9C2QI6CAc=";
     })
 
   ]
@@ -18,12 +18,12 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/g/gcc-12/libgcc-s1_12.2.0-14_amd64.deb";
-      sha256 = "f3d1d48c0599aea85b7f2077a01d285badc42998c1a1e7473935d5cf995c8141";
+      hash = "sha256-89HUjAWZrqhbfyB3oB0oW63EKZjBoedHOTXVz5lcgUE=";
     })
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/g/glibc/libc6_2.36-9+deb12u2_amd64.deb";
-      sha256 = "b50aac01737995d399b49fdfa213236c382e1dc1d402e61c8dcc669af3a41b19";
+      hash = "sha256-tQqsAXN5ldOZtJ/fohMjbDguHcHUAuYcjcxmmvOkGxk=";
     })
 
   ]
@@ -32,7 +32,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/g/gcc-12/libstdc++6_12.2.0-14_amd64.deb";
-      sha256 = "9b1b269020cec6aced3b39f096f7b67edd1f0d4ab24f412cb6506d0800e19cbf";
+      hash = "sha256-mxsmkCDOxqztOznwlve2ft0fDUqyT0EstlBtCADhnL8=";
     })
 
   ]
@@ -41,7 +41,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/b/brotli/libbrotli1_1.0.9-2+b6_amd64.deb";
-      sha256 = "563b4caec1aa5e876bd3355b36e7a38e1484baf5a293b48d1e8bd22db786e4d7";
+      hash = "sha256-VjtMrsGqXodr0zVbNuejjhSEuvWik7SNHovSLbeG5Nc=";
     })
 
   ]
@@ -50,7 +50,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/e/e2fsprogs/libcom-err2_1.47.0-2_amd64.deb";
-      sha256 = "8010e4285276bb344c05ae780deae2fffb45e237116c3a78481365c5954125ec";
+      hash = "sha256-gBDkKFJ2uzRMBa54Deri//tF4jcRbDp4SBNlxZVBJew=";
     })
 
   ]
@@ -59,7 +59,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/k/krb5/libkrb5support0_1.20.1-2+deb12u1_amd64.deb";
-      sha256 = "e489a9282c4b765c29d9eda7c4747e1cb58be71161012c3a57e2a8bc63dc0f5a";
+      hash = "sha256-5ImpKCxLdlwp2e2nxHR+HLWL5xFhASw6V+KovGPcD1o=";
     })
 
   ]
@@ -68,7 +68,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/k/krb5/libk5crypto3_1.20.1-2+deb12u1_amd64.deb";
-      sha256 = "6a91eee690e6ad2207df3a355fc329a58d8e31bf5ca9a9dd4de8f7a1c812ddc5";
+      hash = "sha256-apHu5pDmrSIH3zo1X8MppY2OMb9cqandTej3ocgS3cU=";
     })
 
   ]
@@ -77,7 +77,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/k/keyutils/libkeyutils1_1.6.3-2_amd64.deb";
-      sha256 = "cfac89e6a7a54ff3c6a4f843310e25efeddaa771baeae470bd98bd588c373563";
+      hash = "sha256-z6yJ5qelT/PGpPhDMQ4l7+3ap3G66uRwvZi9WIw3NWM=";
     })
 
   ]
@@ -86,7 +86,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/o/openssl/libssl3_3.0.11-1~deb12u1_amd64.deb";
-      sha256 = "e3348978d10f036948ecabbe540c4c581e79793070a8b7f480a46c34c381ac1f";
+      hash = "sha256-4zSJeNEPA2lI7Ku+VAxMWB55eTBwqLf0gKRsNMOBrB8=";
       name = "libssl3_3.0.11-1deb12u1_amd64.deb";
     })
 
@@ -96,7 +96,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/k/krb5/libkrb5-3_1.20.1-2+deb12u1_amd64.deb";
-      sha256 = "03ebdf235600f4a8a6d4fbc7080de0a776b1a701f43c4e9697944757591d7809";
+      hash = "sha256-A+vfI1YA9Kim1PvHCA3gp3axpwH0PE6Wl5RHV1kdeAk=";
     })
 
   ]
@@ -105,7 +105,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/k/krb5/libgssapi-krb5-2_1.20.1-2+deb12u1_amd64.deb";
-      sha256 = "6631304ce4b5b9ba0af3fdebf088a734aed2d28ffad2a03ba79e4fcb2e226dd6";
+      hash = "sha256-ZjEwTOS1uboK8/3r8IinNK7S0o/60qA7p55Pyy4ibdY=";
     })
 
   ]
@@ -114,7 +114,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libu/libunistring/libunistring2_1.0-2_amd64.deb";
-      sha256 = "d466bbfe011d764d793c1d9d777cad9c7cf65b938e11598f27408171ad95a951";
+      hash = "sha256-1Ga7/gEddk15PB2dd3ytnHz2W5OOEVmPJ0CBca2VqVE=";
     })
 
   ]
@@ -123,7 +123,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libi/libidn2/libidn2-0_2.3.3-1+b1_amd64.deb";
-      sha256 = "d50716d5824083d667427817d506b45d3f59dc77e1ca52de000f3f62d4918afa";
+      hash = "sha256-1QcW1YJAg9ZnQngX1Qa0XT9Z3HfhylLeAA8/YtSRivo=";
     })
 
   ]
@@ -132,7 +132,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/g/gmp/libgmp10_6.2.1+dfsg1-1.1_amd64.deb";
-      sha256 = "187aedef2ed763f425c1e523753b9719677633c7eede660401739e9c893482bd";
+      hash = "sha256-GHrt7y7XY/QlweUjdTuXGWd2M8fu3mYEAXOenIk0gr0=";
     })
 
   ]
@@ -141,7 +141,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/n/nettle/libnettle8_3.8.1-2_amd64.deb";
-      sha256 = "45922e6e289ffd92f0f92d2bb9159e84236ff202d552a461bf10e5335b3f0261";
+      hash = "sha256-RZIubiif/ZLw+S0ruRWehCNv8gLVUqRhvxDlM1s/AmE=";
     })
 
   ]
@@ -150,7 +150,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/n/nettle/libhogweed6_3.8.1-2_amd64.deb";
-      sha256 = "ed8185c28b2cb519744a5a462dcd720d3b332c9b88a1d0002eac06dc8550cb94";
+      hash = "sha256-7YGFwosstRl0SlpGLc1yDTszLJuIodAALqwG3IVQy5Q=";
     })
 
   ]
@@ -159,7 +159,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libf/libffi/libffi8_3.4.4-1_amd64.deb";
-      sha256 = "6d9f6c25c30efccce6d4bceaa48ea86c329a3432abb360a141f76ac223a4c34a";
+      hash = "sha256-bZ9sJcMO/Mzm1LzqpI6obDKaNDKrs2ChQfdqwiOkw0o=";
     })
 
   ]
@@ -168,7 +168,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/p/p11-kit/libp11-kit0_0.24.1-2_amd64.deb";
-      sha256 = "251330faddbf013f060fcdb41f4b0c037c8a6e89ba7c09b04bfcc4e3f0807b22";
+      hash = "sha256-JRMw+t2/AT8GD820H0sMA3yKbom6fAmwS/zE4/CAeyI=";
     })
 
   ]
@@ -177,7 +177,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libt/libtasn1-6/libtasn1-6_4.19.0-2_amd64.deb";
-      sha256 = "eec4dc9d949d2c666b1da3fa762a340e8ba10c3a04d3eed32749a97695c15641";
+      hash = "sha256-7sTcnZSdLGZrHaP6dio0DouhDDoE0+7TJ0mpdpXBVkE=";
     })
 
   ]
@@ -186,7 +186,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/g/gnutls28/libgnutls30_3.7.9-2_amd64.deb";
-      sha256 = "0c8dac5177d72fb9a38dfe28ae5f9fad3331c7c793abbb8e67362760c7ec5c76";
+      hash = "sha256-DI2sUXfXL7mjjf4orl+frTMxx8eTq7uOZzYnYMfsXHY=";
     })
 
   ]
@@ -195,7 +195,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/d/db5.3/libdb5.3_5.3.28+dfsg2-1_amd64.deb";
-      sha256 = "7dc5127b8dd0da80e992ba594954c005ae4359d839a24eb65d0d8129b5235c84";
+      hash = "sha256-fcUSe43Q2oDpkrpZSVTABa5DWdg5ok62XQ2BKbUjXIQ=";
     })
 
   ]
@@ -204,7 +204,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/c/cyrus-sasl2/libsasl2-modules-db_2.1.28+dfsg-10_amd64.deb";
-      sha256 = "3ac4fd6cbe3b3b06e68d24b931bf3eb9385b42f15604a37ed25310e948ca0ee6";
+      hash = "sha256-OsT9bL47OwbmjSS5Mb8+uThbQvFWBKN+0lMQ6UjKDuY=";
     })
 
   ]
@@ -213,7 +213,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/c/cyrus-sasl2/libsasl2-2_2.1.28+dfsg-10_amd64.deb";
-      sha256 = "11ee190ad39f8d7af441d2c8347388b9449434c73acc67b4b372445ac4152efa";
+      hash = "sha256-Ee4ZCtOfjXr0QdLINHOIuUSUNMc6zGe0s3JEWsQVLvo=";
     })
 
   ]
@@ -222,7 +222,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/o/openldap/libldap-2.5-0_2.5.13+dfsg-5_amd64.deb";
-      sha256 = "4b6c30f6554149c594628d945edc6003f0eea8d0cc1341638c0e71375db147ed";
+      hash = "sha256-S2ww9lVBScWUYo2UXtxgA/DuqNDME0FjjA5xN12xR+0=";
     })
 
   ]
@@ -231,7 +231,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/n/nghttp2/libnghttp2-14_1.52.0-1_amd64.deb";
-      sha256 = "faf52ab52cc91e5ca1fec230a51b2b25634409d8fbcbff5c9c8d128bea755b2d";
+      hash = "sha256-+vUqtSzJHlyh/sIwpRsrJWNECdj7y/9cnI0Si+p1Wy0=";
     })
 
   ]
@@ -240,7 +240,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libp/libpsl/libpsl5_0.21.2-1_amd64.deb";
-      sha256 = "4f0d35610204e4e754b057748719744114621f2f6f4202d846c314860a981afb";
+      hash = "sha256-Tw01YQIE5OdUsFd0hxl0QRRiHy9vQgLYRsMUhgqYGvs=";
     })
 
   ]
@@ -249,7 +249,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/z/zlib/zlib1g_1.2.13.dfsg-1_amd64.deb";
-      sha256 = "d7dd1d1411fedf27f5e27650a6eff20ef294077b568f4c8c5e51466dc7c08ce4";
+      hash = "sha256-190dFBH+3yf14nZQpu/yDvKUB3tWj0yMXlFGbcfAjOQ=";
     })
 
   ]
@@ -258,7 +258,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/r/rtmpdump/librtmp1_2.4+20151223.gitfa8646d.1-2+b2_amd64.deb";
-      sha256 = "e1f69020dc2c466e421ec6a58406b643be8b5c382abf0f8989011c1d3df91c87";
+      hash = "sha256-4faQINwsRm5CHsalhAa2Q76LXDgqvw+JiQEcHT35HIc=";
     })
 
   ]
@@ -267,7 +267,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libs/libssh2/libssh2-1_1.10.0-3+b1_amd64.deb";
-      sha256 = "d20a3ee34fa84ad8bd381e8be6e9c2c2ea32347cff5e1169c10e978d43f54f24";
+      hash = "sha256-0go+40+oSti9OB6L5unCwuoyNHz/XhFpwQ6XjUP1TyQ=";
     })
 
   ]
@@ -276,7 +276,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libz/libzstd/libzstd1_1.5.4+dfsg2-5_amd64.deb";
-      sha256 = "6315b5ac38b724a710fb96bf1042019398cb656718b1522279a5185ed39318fa";
+      hash = "sha256-YxW1rDi3JKcQ+5a/EEIBk5jLZWcYsVIieaUYXtOTGPo=";
     })
 
   ]
@@ -285,7 +285,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/c/curl/libcurl4_7.88.1-10+deb12u3_amd64.deb";
-      sha256 = "c4d2cbd54d6cb0a6a0ede613090b1eb6e28cdc05912ac11d617fb0d8dc493cdc";
+      hash = "sha256-xNLL1U1ssKag7eYTCQsetuKM3AWRKsEdYX+w2NxJPNw=";
     })
 
   ]
@@ -294,7 +294,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libp/libpng1.6/libpng16-16_1.6.39-2_amd64.deb";
-      sha256 = "dc32727dca9a87ba317da7989572011669f568d10159b9d8675ed7aedd26d686";
+      hash = "sha256-3DJyfcqah7oxfaeYlXIBFmn1aNEBWbnYZ17Xrt0m1oY=";
     })
 
   ]
@@ -303,7 +303,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/f/freetype/libfreetype6_2.12.1+dfsg-5_amd64.deb";
-      sha256 = "72ef03236f1936e72a0faf86a547425b0eff3c5fd0b43f8669012182cf376354";
+      hash = "sha256-cu8DI28ZNucqD6+GpUdCWw7/PF/QtD+GaQEhgs83Y1Q=";
     })
 
   ]
@@ -312,7 +312,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/a/alsa-lib/libasound2-data_1.2.8-1_all.deb";
-      sha256 = "fe0780d2d3674b2977e0acb0d48b448ad72ba1642564b7dc537f55e839984c2d";
+      hash = "sha256-/geA0tNnSyl34Kyw1ItEitcroWQlZLfcU39V6DmYTC0=";
     })
 
   ]
@@ -321,7 +321,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/a/alsa-lib/libasound2_1.2.8-1+b1_amd64.deb";
-      sha256 = "44c77b076a7b11ae99712439022d822245b1994c435da564ebd320bb676faf4c";
+      hash = "sha256-RMd7B2p7Ea6ZcSQ5Ai2CIkWxmUxDXaVk69Mgu2dvr0w=";
     })
 
   ]
@@ -330,7 +330,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libx/libxau/libxau6_1.0.9-1_amd64.deb";
-      sha256 = "679db1c4579ec7c61079adeaae8528adeb2e4bf5465baa6c56233b995d714750";
+      hash = "sha256-Z52xxFeex8YQea3qroUoresuS/VGW6psViM7mV1xR1A=";
     })
 
   ]
@@ -339,7 +339,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libm/libmd/libmd0_1.0.4-2_amd64.deb";
-      sha256 = "03539fd30c509e27101d13a56e52eda9062bdf1aefe337c07ab56def25a13eab";
+      hash = "sha256-A1Of0wxQnicQHROlblLtqQYr3xrv4zfAerVt7yWhPqs=";
     })
 
   ]
@@ -348,7 +348,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libb/libbsd/libbsd0_0.11.7-2_amd64.deb";
-      sha256 = "bb31cc8b40f962a85b2cec970f7f79cc704a1ae4bad24257a822055404b2c60b";
+      hash = "sha256-uzHMi0D5YqhbLOyXD395zHBKGuS60kJXqCIFVASyxgs=";
     })
 
   ]
@@ -357,7 +357,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libx/libxdmcp/libxdmcp6_1.1.2-3_amd64.deb";
-      sha256 = "ecb8536f5fb34543b55bb9dc5f5b14c9dbb4150a7bddb3f2287b7cab6e9d25ef";
+      hash = "sha256-7LhTb1+zRUO1W7ncX1sUydu0FQp73bPyKHt8q26dJe8=";
     })
 
   ]
@@ -366,7 +366,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libx/libxcb/libxcb1_1.15-1_amd64.deb";
-      sha256 = "fdc61332a3892168f3cc9cfa1fe9cf11a91dc3e0acacbc47cbc50ebaa234cc71";
+      hash = "sha256-/cYTMqOJIWjzzJz6H+nPEakdw+CsrLxHy8UOuqI0zHE=";
     })
 
   ]
@@ -375,7 +375,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libx/libx11/libx11-data_1.8.4-2+deb12u1_all.deb";
-      sha256 = "30dc02bd10805d159a19676de17dbbf3330ec0139a92f7e5b7e5e5453d63832c";
+      hash = "sha256-MNwCvRCAXRWaGWdt4X278zMOwBOakvflt+XlRT1jgyw=";
     })
 
   ]
@@ -384,7 +384,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libx/libx11/libx11-6_1.8.4-2+deb12u1_amd64.deb";
-      sha256 = "6314d111fca4bf6f9aedd504b4daa534ec9b5607e840b67bfdd278a37ec5e506";
+      hash = "sha256-YxTREfykv2+a7dUEtNqlNOybVgfoQLZ7/dJ4o37F5QY=";
     })
 
   ]
@@ -393,7 +393,7 @@
 
     (fetchurl {
       url = "https://snapshot.debian.org/archive/debian/20231124T031419Z/pool/main/libx/libxext/libxext6_1.3.4-1+b1_amd64.deb";
-      sha256 = "504b7be9d7df4f6f4519e8dd4d6f9d03a9fb911a78530fa23a692fba3058cba6";
+      hash = "sha256-UEt76dffT29FGejdTW+dA6n7kRp4Uw+iOmkvujBYy6Y=";
     })
 
   ]
diff --git a/pkgs/applications/audio/mopidy/moped.nix b/pkgs/applications/audio/mopidy/moped.nix
index 3fd52839bb77..079f71ebe8e4 100644
--- a/pkgs/applications/audio/mopidy/moped.nix
+++ b/pkgs/applications/audio/mopidy/moped.nix
@@ -14,7 +14,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "Mopidy-Moped";
-    sha256 = "15461174037d87af93dd59a236d4275c5abf71cea0670ffff24a7d0399a8a2e4";
+    hash = "sha256-FUYRdAN9h6+T3VmiNtQnXFq/cc6gZw//8kp9A5moouQ=";
   };
 
   env.LC_ALL = "en_US.UTF-8";
diff --git a/pkgs/applications/audio/mopidy/musicbox-webclient.nix b/pkgs/applications/audio/mopidy/musicbox-webclient.nix
index 03c44675345c..c20dcb979a59 100644
--- a/pkgs/applications/audio/mopidy/musicbox-webclient.nix
+++ b/pkgs/applications/audio/mopidy/musicbox-webclient.nix
@@ -14,7 +14,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "pimusicbox";
     repo = "mopidy-musicbox-webclient";
     tag = "v${finalAttrs.version}";
-    sha256 = "1lzarazq67gciyn6r8cdms0f7j0ayyfwhpf28z93ydb280mfrrb9";
+    hash = "sha256-aeXsKkBiNT/SR8JdyJ33CsjjgK6NoWysj+wdg7/K6tM=";
   };
 
   build-system = [
diff --git a/pkgs/applications/audio/mopidy/scrobbler.nix b/pkgs/applications/audio/mopidy/scrobbler.nix
index 502281c0871d..e3ebbdbc348d 100644
--- a/pkgs/applications/audio/mopidy/scrobbler.nix
+++ b/pkgs/applications/audio/mopidy/scrobbler.nix
@@ -13,7 +13,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "Mopidy-Scrobbler";
-    sha256 = "11vxgax4xgkggnq4fr1rh2rcvzspkkimck5p3h4phdj3qpnj0680";
+    hash = "sha256-ABkg7cVDNngJHLdMVuOcV//NsoA5ZEewfW++Trp6fYc=";
   };
 
   build-system = [
diff --git a/pkgs/applications/audio/mopidy/somafm.nix b/pkgs/applications/audio/mopidy/somafm.nix
index 3d41ea8af19f..c3a3eef8c304 100644
--- a/pkgs/applications/audio/mopidy/somafm.nix
+++ b/pkgs/applications/audio/mopidy/somafm.nix
@@ -13,7 +13,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "Mopidy-SomaFM";
-    sha256 = "DC0emxkoWfjGHih2C8nINBFByf521Xf+3Ks4JRxNPLM=";
+    hash = "sha256-DC0emxkoWfjGHih2C8nINBFByf521Xf+3Ks4JRxNPLM=";
   };
 
   build-system = [
diff --git a/pkgs/applications/audio/mopidy/soundcloud.nix b/pkgs/applications/audio/mopidy/soundcloud.nix
index 24fb170ecb4c..c95a3ed66447 100644
--- a/pkgs/applications/audio/mopidy/soundcloud.nix
+++ b/pkgs/applications/audio/mopidy/soundcloud.nix
@@ -14,7 +14,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "mopidy";
     repo = "mopidy-soundcloud";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-1Qqbfw6NZ+2K1w+abMBfWo0RAmIRbNyIErEmalmWJ0s=";
+    hash = "sha256-1Qqbfw6NZ+2K1w+abMBfWo0RAmIRbNyIErEmalmWJ0s=";
   };
 
   build-system = [
diff --git a/pkgs/applications/audio/mopidy/subidy.nix b/pkgs/applications/audio/mopidy/subidy.nix
index 0a196a3e97f2..020826f392b2 100644
--- a/pkgs/applications/audio/mopidy/subidy.nix
+++ b/pkgs/applications/audio/mopidy/subidy.nix
@@ -14,7 +14,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "Prior99";
     repo = "mopidy-subidy";
     tag = finalAttrs.version;
-    sha256 = "0c5ghhhrj5v3yp4zmll9ari6r5c6ha8c1izwqshvadn40b02q7xz";
+    hash = "sha256-vx8swALENrWhxvzHwJCChpVsYlaJ0vrJ9WMXmSGErzA=";
   };
 
   build-system = [
diff --git a/pkgs/applications/audio/mopidy/tunein.nix b/pkgs/applications/audio/mopidy/tunein.nix
index e407be232783..0346d42de35e 100644
--- a/pkgs/applications/audio/mopidy/tunein.nix
+++ b/pkgs/applications/audio/mopidy/tunein.nix
@@ -13,7 +13,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "Mopidy-TuneIn";
-    sha256 = "01y1asylscr73yqx071imhrzfzlg07wmqqzkdvpgm6r35marc2li";
+    hash = "sha256-kQqWVS0jm/rubvNjXPkBj373M6wxHNCxHyczTb1WwQc=";
   };
 
   build-system = [
diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index 32e2c1cf9318..ed9db0deeb3e 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -127,12 +127,12 @@ rec {
 
     srcFeature = fetchurl {
       url = "https://tobiasmelcher.github.io/acejumpeclipse/features/acejump.feature_${version}.jar";
-      sha256 = "1szswjxp9g70ibfbv3p8dlq1bngq7nc22kp657z9i9kp8309md2d";
+      hash = "sha256-TbSawEB3ppj+KeZOIZg9+NkVMG3ojr3ciuC8dLvk+us=";
     };
 
     srcPlugin = fetchurl {
       url = "https://tobiasmelcher.github.io/acejumpeclipse/plugins/acejump_${version}.jar";
-      sha256 = "1cn64xj2bm69vnn9db2xxh6kq148v83w5nx3183mrqb59ym3v9kf";
+      hash = "sha256-bqY9qk9l4VwHCqPbwgfaiAQ8DexdrJas3cnUJWQnxrI=";
     };
 
     meta = {
@@ -173,7 +173,7 @@ rec {
 
     src = fetchurl {
       url = "https://www.antlr.org/download/${pname}-${version}.jar";
-      sha256 = "0lm78i2annlczlc2cg5xvby0g1dyl0sh1y5xc2pymjlmr67a1g4k";
+      hash = "sha256-k7ygjsmVyuqvYL34ADWgvoUH/Nq9PCYY/Yxaq0REp1I=";
     };
 
     buildCommand = ''
@@ -197,7 +197,7 @@ rec {
 
     src = fetchurl {
       url = "https://www.antlr.org/download/${pname}-${version}.jar";
-      sha256 = "07f91mjclacrvkl8a307w2abq5wcqp0gcsnh0jg90ddfpqcnsla3";
+      hash = "sha256-Q1FtGb6uNZCeBNBq9sDFjBe8lOAHDIXo3JkpymQNyR0=";
     };
 
     buildCommand = ''
@@ -244,12 +244,12 @@ rec {
 
     srcFeature = fetchurl {
       url = "https://github.com/cypher256/eclipse-encoding-plugin/raw/master/eclipse.encoding.updatesite.snapshot/features/eclipse.encoding.plugin.feature_${version}.jar";
-      sha256 = "1m8ypsc1dwz0y6yhjgxsdi9813d38jllv7javgwvcd30g042a3kx";
+      hash = "sha256-fQ4lCHhgNLb520qeTalEo42AUmy6Pwm98eDzFpi+HtU=";
     };
 
     srcPlugin = fetchurl {
       url = "https://github.com/cypher256/eclipse-encoding-plugin/raw/master/eclipse.encoding.updatesite.snapshot/plugins/mergedoc.encoding_${version}.jar";
-      sha256 = "1n2rzybfcwp3ss2qi0fhd8vm38vdwav8j837lqiqlfcnvzwsk86m";
+      hash = "sha256-1aCp+d+WOYojpmcgibbibaNRN2rQgYiF1uNy5pb/Wdg=";
     };
 
     meta = {
@@ -289,7 +289,7 @@ rec {
     src = fetchzip {
       stripRoot = false;
       url = "mirror://sourceforge/project/eclipse-cs/Eclipse%20Checkstyle%20Plug-in/8.7.0/net.sf.eclipsecs-updatesite_${version}.zip";
-      sha256 = "07fymk705x4mwq7vh2i6frsf67jql4bzrkdzhb4n74zb0g1dib60";
+      hash = "sha256-wKzYwgPrk2PJgr/N/BehWB7jdHYmCrgP5pX0As6s3h0=";
     };
 
     meta = {
@@ -308,12 +308,12 @@ rec {
 
     srcFeature = fetchurl {
       url = "https://eclipse-color-theme.github.io/update/features/com.github.eclipsecolortheme.feature_${version}.jar";
-      sha256 = "128b9b1cib5ff0w1114ns5mrbrhj2kcm358l4dpnma1s8gklm8g2";
+      hash = "sha256-4qFK50M6qGpvIxSVUdkUEuaVa9GWhBA4cK6syMJKC4k=";
     };
 
     srcPlugin = fetchurl {
       url = "https://eclipse-color-theme.github.io/update/plugins/com.github.eclipsecolortheme_${version}.jar";
-      sha256 = "0wz61909bhqwzpqwll27ia0cn3anyp81haqx3rj1iq42cbl42h0y";
+      hash = "sha256-HkBB6GKC4BhkHh0rGND1Vg3LgIpHUMrx/RzDlUAK5nM=";
     };
 
     meta = {
@@ -332,18 +332,18 @@ rec {
 
     srcFeature = fetchurl {
       url = "http://www2.in.tum.de/projects/cup/eclipse/features/CupEclipsePluginFeature_${version}.jar";
-      sha256 = "13nnsf0cqg02z3af6xg45rhcgiffsibxbx6h1zahjv7igvqgkyna";
+      hash = "sha256-yvr58H7xbAnVD9D01VfUzsXHYC7kdePU+AI8zIDT1o4=";
     };
 
     srcPlugins = [
       (fetchurl {
         url = "http://www2.in.tum.de/projects/cup/eclipse/plugins/CupReferencedLibraries_${version_}.jar";
-        sha256 = "0kif8kivrysprva1pxzajm88gi967qf7idhb6ga2xpvsdcris91j";
+        hash = "sha256-MiQdM2t63y7UMwu2eBw+JsWHUJXq9xvUzlf7vONELk4=";
       })
 
       (fetchurl {
         url = "http://www2.in.tum.de/projects/cup/eclipse/plugins/de.tum.in.www2.CupPlugin_${version}.jar";
-        sha256 = "022phbrsny3gb8npb6sxyqqxacx138q5bd7dq3gqxh3kprx5chbl";
+        hash = "sha256-dEFWer5zwI7fwO20VTAaoTPVMfZdm3UtWm94q/OCVwg=";
       })
     ];
 
@@ -390,7 +390,7 @@ rec {
     src = fetchzip {
       stripRoot = false;
       url = "mirror://sourceforge/project/eclemma/01_EclEmma_Releases/2.3.2/eclemma-2.3.2.zip";
-      sha256 = "0w1kwcjh45p7msv5vpc8i6dsqwrnfmjama6vavpnxlji56jd3c43";
+      hash = "sha256-g7DRpClR0m7vVtuoqmR1NnOsm4mI3V22rucWAiXjM3A=";
     };
 
     meta = {
@@ -408,12 +408,12 @@ rec {
 
     srcFeature = fetchurl {
       url = "http://findbugs.cs.umd.edu/eclipse/features/edu.umd.cs.findbugs.plugin.eclipse_${version}.jar";
-      sha256 = "1m9fav2xlb9wrx2d00lpnh2sy0w5yzawynxm6xhhbfdzd0vpfr9v";
+      hash = "sha256-O2V3N2i/uQVhN7Vbz9X3hQOvBbSXAtBEzzwt2sVWLtU=";
     };
 
     srcPlugin = fetchurl {
       url = "http://findbugs.cs.umd.edu/eclipse/plugins/edu.umd.cs.findbugs.plugin.eclipse_${version}.jar";
-      sha256 = "10p3mrbp9wi6jhlmmc23qv7frh605a23pqsc7w96569bsfb5wa8q";
+      hash = "sha256-GCleltMrmWISP0zjO4QqwMDszsZDsFoplCbydFeu44I=";
     };
 
     meta = {
@@ -431,7 +431,7 @@ rec {
 
     src = fetchzip {
       url = "https://github.com/ddekany/jbosstools-freemarker/releases/download/v${version}/freemarker.site-${version}.zip";
-      sha256 = "1qrhi300vk07gi14r445wvy0bvghbjd6c4k7q09pqpaxv6raiczn";
+      hash = "sha256-9rOostldXXwTwGcSZppc8O0F/OaFkExCfAfMDcCIMOM=";
       stripRoot = false;
     };
 
@@ -449,7 +449,7 @@ rec {
     src = fetchzip {
       stripRoot = true;
       url = "https://github.com/eclipse-embed-cdt/eclipse-plugins/archive/v${version}.zip";
-      sha256 = "sha256-0wHRIls48NGDQzD+wuX79Thgiax+VVYVPJw2Z6NEzsg=";
+      hash = "sha256-0wHRIls48NGDQzD+wuX79Thgiax+VVYVPJw2Z6NEzsg=";
     };
 
     meta = {
@@ -469,7 +469,7 @@ rec {
 
     srcFeature = fetchurl {
       url = "https://boothen.github.io/Json-Eclipse-Plugin/features/jsonedit-feature_${version}.jar";
-      sha256 = "0zkg8d8x3l5jpfxi0mz9dn62wmy4fjgpwdikj280fvsklmcw5b86";
+      hash = "sha256-Bq3CWaVTbweQkDM2fp90xFcujG3pVxC7u7LQ0VFDb34=";
     };
 
     srcPlugins =
@@ -529,12 +529,12 @@ rec {
 
     srcFeature = fetchurl {
       url = "http://oss.opensagres.fr/jdt-codemining/snapshot/features/jdt-codemining-feature_${version}.jar";
-      sha256 = "1vy30rsb9xifn4r1r2n84d48g6riadzli1xvhfs1mf5pkm5ljwl6";
+      hash = "sha256-hnJJS523uBq0g7uHSH9TMZuHSCPIihwysS72tHQGw+8=";
     };
 
     srcPlugin = fetchurl {
       url = "http://oss.opensagres.fr/jdt-codemining/snapshot/plugins/org.eclipse.jdt.codemining_${version}.jar";
-      sha256 = "0qdzlqcjcm2i4mwhmcdml0am83z1dayrcmf37ji7vmw6iwdk1xmp";
+      hash = "sha256-t/YwG4+G132iPMNVlr1q4Q9UFaC1sQp5JVFUJhmmv2E=";
     };
 
     meta = {
@@ -556,7 +556,7 @@ rec {
     src = fetchzip {
       stripRoot = false;
       url = "https://github.com/${owner}/${repo}/archive/${rev}.zip";
-      sha256 = "1xfj4j27d1h4bdf2v7f78zi8lz4zkkj7s9kskmsqx5jcs2d459yp";
+      hash = "sha256-16dCmtBMlo51nXomfeScn3yK4kfHnS1cWwSGdoQk0vU=";
       postFetch = ''
         mv "$out/${repo}-${rev}/releases/local-repo/"* "$out/"
       '';
@@ -578,7 +578,7 @@ rec {
     src = fetchzip {
       stripRoot = false;
       url = "https://github.com/spotbugs/spotbugs/releases/download/${version}/eclipsePlugin.zip";
-      sha256 = "0aanqwx3gy1arpbkqd846381hiy6272lzwhfjl94x8jhfykpqqbj";
+      hash = "sha256-cmF8p3dQok4SlQ7yT8URxkcY0DAENTzXzSr4NzrHVik=";
     };
 
     meta = {
@@ -623,7 +623,7 @@ rec {
     src = fetchzip {
       stripRoot = false;
       url = "https://github.com/${owner}/${repo}/releases/download/${version}/vrapper_${version}_${date}.zip";
-      sha256 = "0nyirf6km97q211cxfy01kidxac20m8ba3kk9xj73ykrhsk3cxjp";
+      hash = "sha256-V3Y2poZ5+nFkT3MOtVAFgqne4gzAu85CEPikOo3L0Vs=";
     };
 
     meta = {
@@ -642,12 +642,12 @@ rec {
 
     srcFeature = fetchurl {
       url = "http://dadacoalition.org/yedit/features/org.dadacoalition.yedit.feature_${version}-RELEASE.jar";
-      sha256 = "0rps73y19gwlrdr8jjrg3rhcaaagghnmri8297inxc5q2dvg0mlk";
+      hash = "sha256-k1bwdhO4sG7jSQLFXC18TynFYB4vS4lyy5S/FPw4+mY=";
     };
 
     srcPlugin = fetchurl {
       url = "http://dadacoalition.org/yedit/plugins/org.dadacoalition.yedit_${version}-RELEASE.jar";
-      sha256 = "1wpyw4z28ka60z36f8m71kz1giajcm26wb9bpv18sjiqwdgx9v0z";
+      hash = "sha256-H+zUX+M4So3CvistbkRlUsUX/gynImfGB0ZNJD7h/vI=";
     };
 
     meta = {
@@ -665,7 +665,7 @@ rec {
 
     src = fetchurl {
       url = "http://archive.eclipse.org/tools/gef/downloads/drops/${version}/R201408150207/GEF-${pname}-${version}.zip";
-      sha256 = "01scn7cmcrjcp387spjm8ifgwrwwi77ypildandbisfvhj3qqs7m";
+      hash = "sha256-9WiMh4Tb6biaVY3G68+JnGf+XERVXn3QuExmVtmxTAc=";
     };
 
     meta = {
diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
index af56ba9147eb..a2fbe9c5c89c 100644
--- a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
+++ b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
@@ -44,7 +44,7 @@ let
         owner = "clojupyter";
         repo = "clojupyter";
         tag = version;
-        sha256 = "sha256-BCzcPnLSonm+ELFU4JIIzLPlVnP0VzlrRSGxOd/LFow=";
+        hash = "sha256-BCzcPnLSonm+ELFU4JIIzLPlVnP0VzlrRSGxOd/LFow=";
       };
 
       buildInputs = [ imagemagick ];
diff --git a/pkgs/applications/editors/jupyter-kernels/octave/kernel.nix b/pkgs/applications/editors/jupyter-kernels/octave/kernel.nix
index de84b09b0d25..71d56ac01427 100644
--- a/pkgs/applications/editors/jupyter-kernels/octave/kernel.nix
+++ b/pkgs/applications/editors/jupyter-kernels/octave/kernel.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "octave_kernel";
     inherit (finalAttrs) version;
-    sha256 = "sha256-5ki2lekfK7frPsmPBIzYQOfANCUY9x+F2ZRAQSdPTxo=";
+    hash = "sha256-5ki2lekfK7frPsmPBIzYQOfANCUY9x+F2ZRAQSdPTxo=";
   };
 
   propagatedBuildInputs = [
diff --git a/pkgs/applications/editors/jupyter-kernels/wolfram/kernel.nix b/pkgs/applications/editors/jupyter-kernels/wolfram/kernel.nix
index d74f7ad07d91..c692f82ef98b 100644
--- a/pkgs/applications/editors/jupyter-kernels/wolfram/kernel.nix
+++ b/pkgs/applications/editors/jupyter-kernels/wolfram/kernel.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "WolframResearch";
     repo = "WolframLanguageForJupyter";
     rev = "v${finalAttrs.version}";
-    sha256 = "19d9dvr0bv7iy0x8mk4f576ha7z7h7id39nyrggwf9cp7gymxf47";
+    hash = "sha256-h7he/TuXJcffy96m0eKB5x8FzSmOzIo68PHsBfJuqaU=";
   };
 
   dontConfigure = true;
diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index 9d063c888f1b..6cad17a9d586 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -13,7 +13,7 @@
   vimrc ? fetchurl {
     name = "default-vimrc";
     url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/68f6d131750aa778807119e03eed70286a17b1cb/trunk/archlinux.vim";
-    sha256 = "18ifhv5q9prd175q3vxbqf6qyvkk6bc7d2lhqdk0q78i68kv9y0c";
+    hash = "sha256-DPi0JzIRHQxmw5CKdtgyc26PjcOr74HLCS3fhMuGLqI=";
   },
 }:
 
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
index 72a28cfb4ee6..ed73064534a6 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-markdown-composer/default.nix
@@ -11,7 +11,7 @@ let
     owner = "euclio";
     repo = "vim-markdown-composer";
     rev = "4f53f1c6e41c8fb916c50b50e18284d923f0f3cd";
-    sha256 = "sha256-QODj8J2d2Qo8/B0rv5HthSidZcBgY11oNKwT8jCO6kI=";
+    hash = "sha256-QODj8J2d2Qo8/B0rv5HthSidZcBgY11oNKwT8jCO6kI=";
   };
 
   vim-markdown-composer-bin = rustPlatform.buildRustPackage {
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 7f8cd45eb4fe..cffd4754212f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1026,7 +1026,7 @@ assertNoAdditions {
       (fetchpatch {
         name = "fix-deprecated-function-call.patch";
         url = "https://github.com/zbirenbaum/copilot-cmp/commit/06430ebf99834ebc5d86c63816e409f4cb51fe79.patch";
-        sha256 = "sha256-YOJPFC+qbyURFU58tAiAqbamQLmi7ovnJGkOeOTUPH0=";
+        hash = "sha256-YOJPFC+qbyURFU58tAiAqbamQLmi7ovnJGkOeOTUPH0=";
       })
     ];
   };
@@ -1155,12 +1155,12 @@ assertNoAdditions {
       (fetchpatch {
         name = "drop_python2_pt1.patch";
         url = "https://github.com/JazzCore/ctrlp-cmatcher/commit/3abad6ea155a7f6e138e1de3ac5428177bfb0254.patch";
-        sha256 = "sha256-fn2puqYeJdPTdlTT4JjwVz7b3A+Xcuj/xtP6TETlB1U=";
+        hash = "sha256-fn2puqYeJdPTdlTT4JjwVz7b3A+Xcuj/xtP6TETlB1U=";
       })
       (fetchpatch {
         name = "drop_python2_pt2.patch";
         url = "https://github.com/JazzCore/ctrlp-cmatcher/commit/385c8d02398dbb328b1a943a94e7109fe6473a08.patch";
-        sha256 = "sha256-yXKCq8sqO0Db/sZREuSeqKwKO71cmTsAvWftoOQehZo=";
+        hash = "sha256-yXKCq8sqO0Db/sZREuSeqKwKO71cmTsAvWftoOQehZo=";
       })
     ];
     buildInputs = with python3.pkgs; [
@@ -4826,7 +4826,7 @@ assertNoAdditions {
     let
       unicode-data = fetchurl {
         url = "http://www.unicode.org/Public/UNIDATA/UnicodeData.txt";
-        sha256 = "16b0jzvvzarnlxdvs2izd5ia0ipbd87md143dc6lv6xpdqcs75s9";
+        hash = "sha256-SZejGW63m00Na4OEVg9q60agYmk/Cr1bpzarv/eXYJk=";
       };
     in
     super.unicode-vim.overrideAttrs (old: {
@@ -5205,7 +5205,7 @@ assertNoAdditions {
       (fetchpatch {
         # https://github.com/xolox/vim-easytags/pull/170 fix version detection for universal-ctags
         url = "https://github.com/xolox/vim-easytags/commit/46e4709500ba3b8e6cf3e90aeb95736b19e49be9.patch";
-        sha256 = "0x0xabb56xkgdqrg1mpvhbi3yw4d829n73lsnnyj5yrxjffy4ax4";
+        hash = "sha256-pCvinZM9+yK9tZqOY5NAjXA/4oL71vAybm92U9ZSHXQ=";
       })
     ];
     meta = old.meta // {
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4787c0142293..f493c8068f1a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5045,7 +5045,7 @@ let
         vsix = fetchurl {
           name = "${mktplcRef.publisher}-${mktplcRef.name}.vsix";
           url = "https://github.com/valentjn/vscode-ltex/releases/download/${mktplcRef.version}/vscode-ltex-${mktplcRef.version}-offline-linux-x64.vsix";
-          sha256 = "1nlrijjwc35n1xgb5lgnr4yvlgfcxd0vdj93ip8lv2xi8x1ni5f6";
+          hash = "sha256-xpVoQ0exi03RjSPJtkHrzD26Pcn20bJeD7YMxqWMmdo=";
         };
 
         nativeBuildInputs = [
diff --git a/pkgs/applications/emulators/kega-fusion/default.nix b/pkgs/applications/emulators/kega-fusion/default.nix
index 2805290392ac..42368527f40a 100644
--- a/pkgs/applications/emulators/kega-fusion/default.nix
+++ b/pkgs/applications/emulators/kega-fusion/default.nix
@@ -40,12 +40,12 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://www.carpeludum.com/download/Fusion363x.tar.gz";
-    sha256 = "14s6czy20h5khyy7q95hd7k77v17ssafv9l6lafkiysvj2nmw94g";
+    hash = "sha256-jyRerZBb+zidooam7ZTWJ+xz5mmwJHy8h7NAIPxnRpM=";
   };
 
   plugins = fetchurl {
     url = "https://www.carpeludum.com/download/PluginsLinux.tar.gz";
-    sha256 = "0d623cvh6n5ijj3wb64g93mxx2xbichsn7hj7brbb0ndw5cs70qj";
+    hash = "sha256-EoOjWeHNgrXyOhIeqyGLq4ve60iPmMWHlLFYAzcbwjQ=";
   };
 
   runner = writeText "kega-fusion" ''
diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
index 9a22118e0eb8..bc0f9a2530fc 100644
--- a/pkgs/applications/graphics/gimp/plugins/default.nix
+++ b/pkgs/applications/graphics/gimp/plugins/default.nix
@@ -146,7 +146,7 @@ lib.makeScope pkgs.newScope (
       version = "0-unstable-2017-08-25";
       src = fetchurl {
         url = "https://github.com/pixlsus/registry.gimp.org_static/raw/master/registry.gimp.org/files/Lightning.scm";
-        sha256 = "c14a8f4f709695ede3f77348728a25b3f3ded420da60f3f8de3944b7eae98a49";
+        hash = "sha256-wUqPT3CWle3j93NIcools/Pe1CDaYPP43jlEt+rpikk=";
       };
     };
   }
diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 9a8426912a17..8f6c7b5202dc 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://inkscape.org/release/inkscape-${finalAttrs.version}/source/archive/xz/dl/inkscape-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-u85XU6Hgi4caXPFsZl6wYHAKqrmmo3ncY/TE2bO4hW4=";
+    hash = "sha256-u85XU6Hgi4caXPFsZl6wYHAKqrmmo3ncY/TE2bO4hW4=";
   };
 
   # Inkscape hits the ARGMAX when linking on macOS. It appears to be
diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
index ed296d119eda..05128203a7aa 100644
--- a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
@@ -31,7 +31,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "fablabnbg";
     repo = "inkscape-silhouette";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-MfR88BuaAx6n5XRIjslpIk4PnDf6TLU9AsmHxKkcFS0=";
+    hash = "sha256-MfR88BuaAx6n5XRIjslpIk4PnDf6TLU9AsmHxKkcFS0=";
   };
 
   patches = [
diff --git a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
index 2e2fd2abe665..4b0df28cc128 100644
--- a/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/textext/default.nix
@@ -28,7 +28,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "textext";
     repo = "textext";
     tag = finalAttrs.version;
-    sha256 = "sha256-fEPSpI9uO+r3d5p+gV1XcorYvUPw0sLgG9nHUPeTtYs=";
+    hash = "sha256-fEPSpI9uO+r3d5p+gV1XcorYvUPw0sLgG9nHUPeTtYs=";
   };
 
   patches = [
diff --git a/pkgs/applications/graphics/sane/drivers.nix b/pkgs/applications/graphics/sane/drivers.nix
index 9f1a644f4fac..22505cb01e4f 100644
--- a/pkgs/applications/graphics/sane/drivers.nix
+++ b/pkgs/applications/graphics/sane/drivers.nix
@@ -7,7 +7,7 @@
     owner = "stevleibelt";
     repo = "scansnap-firmware";
     rev = "96c3a8b2a4e4f1ccc4e5827c5eb5598084fd17c8";
-    sha256 = "1inchnvaqyw9d0skpg8hp5rpn27c09q58lsr42by4bahpbx5qday";
+    hash = "sha256-XjVc+rpQLeKXIFlTVHAC7Ah7c7kQvTs1aIl7rLaFzMY=";
     meta.license = lib.licenses.unfree;
   };
 }
diff --git a/pkgs/applications/graphics/sane/frontends.nix b/pkgs/applications/graphics/sane/frontends.nix
index 6c854e10d65c..074ffc052a8a 100644
--- a/pkgs/applications/graphics/sane/frontends.nix
+++ b/pkgs/applications/graphics/sane/frontends.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://alioth-archive.debian.org/releases/sane/${finalAttrs.pname}/${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    sha256 = "1ad4zr7rcxpda8yzvfkq1rfjgx9nl6lan5a628wvpdbh3fn9v0z7";
+    hash = "sha256-54OdrBtwtbs5EkYVq6ihNvUnXQ54uv09Uu12lk/+pKk=";
   };
 
   # add all fedora patches. fix gcc-14 build among other things
diff --git a/pkgs/applications/graphics/tesseract/tesseract5.nix b/pkgs/applications/graphics/tesseract/tesseract5.nix
index 5418abb8e37d..2585d708b0c0 100644
--- a/pkgs/applications/graphics/tesseract/tesseract5.nix
+++ b/pkgs/applications/graphics/tesseract/tesseract5.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tesseract-ocr";
     repo = "tesseract";
     rev = finalAttrs.version;
-    sha256 = "sha256-n+ZtLAVi6+dOusK040i/sSjJqw58Ef62uTeimYbMUHk=";
+    hash = "sha256-n+ZtLAVi6+dOusK040i/sSjJqw58Ef62uTeimYbMUHk=";
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/applications/graphics/unigine-sanctuary/default.nix b/pkgs/applications/graphics/unigine-sanctuary/default.nix
index 503cbdd28cfa..1b403fd912c7 100644
--- a/pkgs/applications/graphics/unigine-sanctuary/default.nix
+++ b/pkgs/applications/graphics/unigine-sanctuary/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://assets.unigine.com/d/Unigine_Sanctuary-${version}.run";
-    sha256 = "sha256-KKi70ctkEm+tx0kjBMWVKMLDrJ1TsPH+CKLDMXA6OdU=";
+    hash = "sha256-KKi70ctkEm+tx0kjBMWVKMLDrJ1TsPH+CKLDMXA6OdU=";
   };
 
   libPath = lib.makeLibraryPath [
diff --git a/pkgs/applications/graphics/unigine-tropics/default.nix b/pkgs/applications/graphics/unigine-tropics/default.nix
index 67cea522ae00..6a1f178223db 100644
--- a/pkgs/applications/graphics/unigine-tropics/default.nix
+++ b/pkgs/applications/graphics/unigine-tropics/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://assets.unigine.com/d/Unigine_Tropics-${version}.run";
-    sha256 = "sha256-/eA1i42/PMcoBbUJIGS66j7QpZ13oPkOi1Y6Q27TikU=";
+    hash = "sha256-/eA1i42/PMcoBbUJIGS66j7QpZ13oPkOi1Y6Q27TikU=";
   };
 
   libPath = lib.makeLibraryPath [
diff --git a/pkgs/applications/misc/ape/default.nix b/pkgs/applications/misc/ape/default.nix
index b8af52d2aa47..ff5b7b98526f 100644
--- a/pkgs/applications/misc/ape/default.nix
+++ b/pkgs/applications/misc/ape/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
     owner = "Attempto";
     repo = "APE";
     rev = "113b81621262d7a395779465cb09397183e6f74c";
-    sha256 = "0xyvna2fbr18hi5yvm0zwh77q02dfna1g4g53z9mn2rmlfn2mhjh";
+    hash = "sha256-UMIqrKM1C1vTH+WRF5R1TQB8DuQf1O1LhCjk5YSy23c=";
   };
 
   patchPhase = ''
diff --git a/pkgs/applications/misc/electrum/grs.nix b/pkgs/applications/misc/electrum/grs.nix
index 61794174428f..f37d91ffd3e7 100644
--- a/pkgs/applications/misc/electrum/grs.nix
+++ b/pkgs/applications/misc/electrum/grs.nix
@@ -39,7 +39,7 @@ python3.pkgs.buildPythonApplication {
     owner = "Groestlcoin";
     repo = "electrum-grs";
     tag = "v${version}";
-    sha256 = "1k078jg3bw4n3kcxy917m30x1skxm679w8hcw8mlxb94ikrjc66h";
+    hash = "sha256-0Bgm84wkrU4r4gwino6pferQwagnJN/ZHJbwNZ5EB8w=";
   };
 
   nativeBuildInputs = lib.optionals enableQt [ qt5.wrapQtAppsHook ];
diff --git a/pkgs/applications/misc/electrum/ltc.nix b/pkgs/applications/misc/electrum/ltc.nix
index 75cfb73d5d52..7280f9e598ec 100644
--- a/pkgs/applications/misc/electrum/ltc.nix
+++ b/pkgs/applications/misc/electrum/ltc.nix
@@ -34,7 +34,7 @@ let
     owner = "pooler";
     repo = "electrum-ltc";
     rev = version;
-    sha256 = "sha256-qu72LIV07pgHqvKv+Kcw9ZmNk6IBz+4/vdJELlT5tE4=";
+    hash = "sha256-qu72LIV07pgHqvKv+Kcw9ZmNk6IBz+4/vdJELlT5tE4=";
 
     postFetch = ''
       mv $out ./all
diff --git a/pkgs/applications/misc/ikiwiki/default.nix b/pkgs/applications/misc/ikiwiki/default.nix
index 873074ca711a..9b399a867fd7 100644
--- a/pkgs/applications/misc/ikiwiki/default.nix
+++ b/pkgs/applications/misc/ikiwiki/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://debian/pool/main/i/ikiwiki/ikiwiki_${version}.orig.tar.xz";
-    sha256 = "0skrc8r4wh4mjfgw1c94awr5sacfb9nfsbm4frikanc9xsy16ksr";
+    hash = "sha256-WU8TvO6JWTVjdqQu7WxajildMlckscCfk5VATjJieWo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       name = "Catch-up-to-highlight-4.0-API-change";
       url = "http://source.ikiwiki.branchable.com/?p=source.git;a=patch;h=9ea3f9dfe7c0341f4e002b48728b8139293e19d0";
-      sha256 = "16s4wvsfclx0a5cm2awr69dvw2vsi8lpm0d7kyl5w0kjlmzfc7h9";
+      hash = "sha256-CR7mfqVyAl6on6eBeimKegu+WzKZK1FZUaBT5vTmRJs=";
     })
   ];
 
diff --git a/pkgs/applications/misc/orpie/default.nix b/pkgs/applications/misc/orpie/default.nix
index 8c99c0830ca0..37fc5fcf99ac 100644
--- a/pkgs/applications/misc/orpie/default.nix
+++ b/pkgs/applications/misc/orpie/default.nix
@@ -12,7 +12,7 @@ ocamlPackages.buildDunePackage rec {
     owner = "pelzlpj";
     repo = "orpie";
     tag = "release-${version}";
-    sha256 = "sha256-LwhH2BO4p8Y8CB2pNkl2heIR7yh42erdTcDsxgy1ouc=";
+    hash = "sha256-LwhH2BO4p8Y8CB2pNkl2heIR7yh42erdTcDsxgy1ouc=";
   };
 
   patches = [ ./prefix.patch ];
diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 2be33bf0e09f..12e012f94c79 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -141,7 +141,7 @@ rec {
       owner = "sharpbracket";
       repo = "redshift";
       rev = "v${version}";
-      sha256 = "12cb4gaqkybp4bkkns8pam378izr2mwhr2iy04wkprs2v92j7bz6";
+      hash = "sha256-5q8jRdpC5zs5AT6KDHkV+Ud0RlUXaTvnInf5idUji4k=";
     };
 
     meta = {
diff --git a/pkgs/applications/misc/sweethome3d/linux.nix b/pkgs/applications/misc/sweethome3d/linux.nix
index c76a9d54ca18..3d5468d26e84 100644
--- a/pkgs/applications/misc/sweethome3d/linux.nix
+++ b/pkgs/applications/misc/sweethome3d/linux.nix
@@ -40,11 +40,11 @@ let
   icons = {
     "32x32" = fetchurl {
       url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon32x32.png";
-      sha256 = "1r2fhfg27mx00nfv0qj66rhf719s2g1vhdis7bdc9mqk9x0mb0ir";
+      hash = "sha256-OYJVQU8T18TaOjo2uMMTOoXjYDZGYrCdBaDXI56DTuQ=";
     };
     "48x48" = fetchurl {
       url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon48x48.png";
-      sha256 = "1ap6d75dyqqvx21wddvn8vw2apq3v803vmbxdriwd0dw9rq3zn4g";
+      hash = "sha256-j9g/cE68gcZjbn3VPQDaA18l+EZ2t8aD6Btj38pp5qo=";
     };
   };
 
diff --git a/pkgs/applications/misc/xpdf/libxpdf.nix b/pkgs/applications/misc/xpdf/libxpdf.nix
index 42e93c79eb47..08dbf7afee4d 100644
--- a/pkgs/applications/misc/xpdf/libxpdf.nix
+++ b/pkgs/applications/misc/xpdf/libxpdf.nix
@@ -10,29 +10,29 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://dl.xpdfreader.com/old/xpdf-3.02.tar.gz";
-    sha256 = "000zq4ddbwyxiki4vdwpmxbnw5n9hsg9hvwra2p33hslyib7sfmk";
+    hash = "sha256-szp9VvRUwzGuUJlvmJ6GyRZuV6+Xt03ijN3z1RrBHwA=";
   };
 
   patches = [
     (fetchurl {
       url = "https://dl.xpdfreader.com/old/xpdf-3.02pl1.patch";
-      sha256 = "1wxv9l0d2kkwi961ihpdwi75whdvk7cgqxkbfym8cjj11fq17xjq";
+      hash = "sha256-WPYTsAtBSoaqd2t2/NiZu0FeTuTtwhhMinxO0QBNu/M=";
     })
     (fetchurl {
       url = "https://dl.xpdfreader.com/old/xpdf-3.02pl2.patch";
-      sha256 = "1nfrgsh9xj0vryd8h65myzd94bjz117y89gq0hzji9dqn23xihfi";
+      hash = "sha256-0cHYh7C4pSg/BPgl5E8IXy6S2ve1GIiazxvInqB+2dk=";
     })
     (fetchurl {
       url = "https://dl.xpdfreader.com/old/xpdf-3.02pl3.patch";
-      sha256 = "0jskkv8x6dqr9zj4azaglas8cziwqqrkbbnzrpm2kzrvsbxyhk2r";
+      hash = "sha256-WUzo+9I7/ynqzd+uNTPGPH6GtKJPfUXkTxk309GeU0s=";
     })
     (fetchurl {
       url = "https://dl.xpdfreader.com/old/xpdf-3.02pl4.patch";
-      sha256 = "1c48h7aizx0ngmzlzw0mpja1w8vqyy3pg62hyxp7c60k86al715h";
+      hash = "sha256-sIRDlUETGHZu91CYd4f3eCMelLwV8E9/fRb0H9WBiLA=";
     })
     (fetchurl {
       url = "https://dl.xpdfreader.com/old/xpdf-3.02pl5.patch";
-      sha256 = "1fki66pw56yr6aw38f6amrx7wxwcxbx4704pjqq7pqqr784b7z4j";
+      hash = "sha256-kvyzCDoZ43swlpeAQ/rqjHd+eq7KODS4Mtmbwq8xcbo=";
     })
     ./xpdf-3.02-protection.patch
     ./libxpdf.patch
diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix
index ad019170b4d2..84d2045880d0 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-git.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     owner = "aslafy-z";
     repo = "helm-git";
     rev = "v${version}";
-    sha256 = "sha256-JSy6bI6XHW4JkXwffbfSFJj46BUqJvRG83sfOi8AcHM=";
+    hash = "sha256-JSy6bI6XHW4JkXwffbfSFJj46BUqJvRG83sfOi8AcHM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/applications/networking/instant-messengers/bitlbee/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee/default.nix
index ff22c61e12f9..c50234d98397 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee/default.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://bitlbee/src/bitlbee-${version}.tar.gz";
-    sha256 = "0zhhcbcr59sx9h4maf8zamzv2waya7sbsl7w74gbyilvy93dw5cz";
+    hash = "sha256-nxXeRvKbRr8eOfxQvfRRXnGxf1UfOVUJTF2nktliEH4=";
   };
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optional doCheck check;
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     # This should be dropped once the issue is fixed upstream.
     (fetchpatch {
       url = "https://github.com/bitlbee/bitlbee/commit/6ff651b3ec93e5fd74f80766d5e9714d963137bc.diff";
-      sha256 = "144dpm4kq7c268fpww1q3n88ayg068n73fbabr5arh1zryw48qfv";
+      hash = "sha256-22FEuM8/wKxKXmq5cSwy4HmFkB04cH4dMoIdPEm9jZA=";
     })
   ];
 
diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
index 16ddd0cf6ac0..2c0115fd3819 100644
--- a/pkgs/applications/networking/instant-messengers/franz/default.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/default.nix
@@ -10,7 +10,7 @@ mkFranzDerivation rec {
   version = "5.11.0";
   src = fetchurl {
     url = "https://github.com/meetfranz/franz/releases/download/v${version}/franz_${version}_amd64.deb";
-    sha256 = "sha256-4+HeH9lY5/2fswSwzMPM1Idllj01zU7nmlLOMYfcSsU=";
+    hash = "sha256-4+HeH9lY5/2fswSwzMPM1Idllj01zU7nmlLOMYfcSsU=";
   };
   meta = {
     description = "Free messaging app that combines chat & messaging services into one application";
diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix
index 1cd3079cf223..735e559df220 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-soci/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     (fetchpatch {
       name = "fix-backend-search-path.patch";
       url = "https://github.com/SOCI/soci/commit/56c93afc467bdba8ffbe68739eea76059ea62f7a.patch";
-      sha256 = "sha256-nC/39pn3Cv5e65GgIfF3l64/AbCsfZHPUPIWETZFZAY=";
+      hash = "sha256-nC/39pn3Cv5e65GgIfF3l64/AbCsfZHPUPIWETZFZAY=";
     })
   ];
 
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index 491df0426dc4..cc65199cf20e 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -50,7 +50,7 @@ let
 
     src = fetchurl {
       url = "mirror://sourceforge/pidgin/pidgin-${version}.tar.bz2";
-      sha256 = "sha256-D/yZlN7xAmD5ilXNEy3u+o3EqYNUUcwOmCdHvUWOI1Y=";
+      hash = "sha256-D/yZlN7xAmD5ilXNEy3u+o3EqYNUUcwOmCdHvUWOI1Y=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/carbons/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/carbons/default.nix
index 75ec27f6e5fc..f844cd1c7153 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/carbons/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/carbons/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     owner = "gkdr";
     repo = "carbons";
     rev = "v${version}";
-    sha256 = "sha256-qiyIvmJbRmCrAi/93UxDVtO76nSdtzUVfT/sZGxxAh8=";
+    hash = "sha256-qiyIvmJbRmCrAi/93UxDVtO76nSdtzUVfT/sZGxxAh8=";
   };
 
   makeFlags = [ "PURPLE_PLUGIN_DIR=$(out)/lib/pidgin" ];
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/otr/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/otr/default.nix
index 192b82ee92bd..0775bc45a3ed 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/otr/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/otr/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   version = "4.0.2";
   src = fetchurl {
     url = "https://otr.cypherpunks.ca/pidgin-otr-${version}.tar.gz";
-    sha256 = "1i5s9rrgbyss9rszq6c6y53hwqyw1k86s40cpsfx5ccl9bprxdgl";
+    hash = "sha256-9LWe70qUsdKdvgwQbdAM3GMOR/GGGfx1Tlr79XJOusQ=";
   };
 
   postInstall = "ln -s \$out/lib/pidgin \$out/share/pidgin-otr";
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-latex/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-latex/default.nix
index 011294e54cee..b9a28ddf9aa8 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-latex/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-latex/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "mirror://sourceforge/pidgin-latex/pidgin-latex_${version}.tar.bz2";
-    sha256 = "9c850aee90d7e59de834f83e09fa6e3e51b123f06e265ead70957608ada95441";
+    hash = "sha256-nIUK7pDX5Z3oNPg+CfpuPlGxI/BuJl6tcJV2CK2pVEE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-osd/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-osd/default.nix
index c7b83346aa2a..25053ab0e838 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-osd/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-osd/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
     owner = "edanaher";
     repo = "pidgin-osd";
     rev = "${pname}-${version}";
-    sha256 = "07wa9anz99hnv6kffpcph3fbq8mjbyq17ij977ggwgw37zb9fzb5";
+    hash = "sha256-ZX2X1j+DP/7eOUnGE7BfsiK83ICXXeem2Ram9K1Kih8=";
   };
 
   # autoreconf is run such that it *really* wants all the files, and there's no
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-xmpp-receipts/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-xmpp-receipts/default.nix
index 5528929ae940..92e8c12f4cf6 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-xmpp-receipts/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-xmpp-receipts/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
     owner = "noonien-d";
     repo = "pidgin-xmpp-receipts";
     rev = "release_${version}";
-    sha256 = "13kwaymzkymjsdv8q95byd173i4vanj211vgx9cm0y8ag2r3cjsb";
+    hash = "sha256-S0s2sngKeVBZ6m+HIKRVm8RxQvOrJIx207L6+atXfI4=";
   };
 
   buildInputs = [ pidgin ];
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-discord/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-discord/default.nix
index 90c4f10d6ded..cde829b0b17c 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-discord/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
     owner = "EionRobb";
     repo = "purple-discord";
     rev = "b7ac72399218d2ce011ac84bb171b572560aa2d2";
-    sha256 = "0xvj9rdvgsvcr55sk9m40y07rchg699l1yr98xqwx7sc2sba3814";
+    hash = "sha256-JKChlhZMn85xRyn7QFMyD7J8gAekpqlLyWzrt1tOcnc=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-googlechat/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-googlechat/default.nix
index 5a52ce1fe8ab..2d4d802f808a 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-googlechat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-googlechat/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation {
     owner = "EionRobb";
     repo = "purple-googlechat";
     rev = "56ba7f79883eca67d37629d365776f6c0b40abdc";
-    sha256 = "sha256-iTYVgYI9+6rqqBl5goeEAXpK8FgHDv0MmPsV/82reWA=";
+    hash = "sha256-iTYVgYI9+6rqqBl5goeEAXpK8FgHDv0MmPsV/82reWA=";
   };
 
   nativeBuildInputs = [ protobufc ];
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-slack/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-slack/default.nix
index e492c1f4ef9e..8a38ad04abeb 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-slack/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     owner = "dylex";
     repo = "slack-libpurple";
     rev = "2e9fa028224b02e29473b1b998fc1e5f487e79ec";
-    sha256 = "1sksqshiwldd32k8jmiflp2pcax31ym6rypr4qa4v5vdn907g80m";
+    hash = "sha256-FaB3QLJtl00UJvn6bKoPoyt2xaUuVommGK1RHqHGeuo=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/sipe/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/sipe/default.nix
index a2ad6df35052..9f49ed4461f1 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/sipe/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/sipe/default.nix
@@ -16,20 +16,20 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/sipe/${pname}-${version}.tar.gz";
-    sha256 = "0262sz00iqxylx0xfyr48xikhiqzr8pg7b4b7vwj5iv4qxpxv939";
+    hash = "sha256-aaTdb8dkxyL5Pous8y7KH0c4Y0cke9dBp77jCMDXwgg=";
   };
 
   patches = [
     # add sipe_utils_memdup() function
     (fetchpatch {
       url = "https://repo.or.cz/siplcs.git/patch/567d0ddc0692adfef5f15d0d383825a9b2ea4b49";
-      sha256 = "24L8ZfoOGc3JoTCGxuTNjuHzt5QgFDu1+vSoJpGvde4=";
+      hash = "sha256-24L8ZfoOGc3JoTCGxuTNjuHzt5QgFDu1+vSoJpGvde4=";
     })
     # replace g_memdup() with sipe_utils_memdup()
     # g_memdup is deprecatein newer Glib
     (fetchpatch {
       url = "https://repo.or.cz/siplcs.git/patch/583a734e63833f03d11798b7b0d59a17d08ae60f";
-      sha256 = "Ai6Czpy/FYvBi4GZR7yzch6OcouJgfreI9HcojhGVV4=";
+      hash = "sha256-Ai6Czpy/FYvBi4GZR7yzch6OcouJgfreI9HcojhGVV4=";
     })
     ./0001-fix-libxml-error-signature.patch
   ];
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/window-merge/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/window-merge/default.nix
index aa28e7be082e..97208afde76a 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/window-merge/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/window-merge/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/downloads/dm0-/window_merge/window_merge-${version}.tar.gz";
-    sha256 = "0cb5rvi7jqvm345g9mlm4wpq0240kcybv81jpw5wlx7hz0lwi478";
+    hash = "sha256-6JDIKfjwdMoLvzKgvTybgAiALyeV1vQKGXVjeeLOZTE=";
   };
 
   buildInputs = [ pidgin ];
diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index a11c3d74599c..e19ecf950bf4 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -138,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     let
       test-database = fetchurl {
         url = "https://notmuchmail.org/releases/test-databases/database-v1.tar.xz";
-        sha256 = "1lk91s00y4qy4pjh8638b5lfkgwyl282g1m27srsf7qfn58y16a2";
+        hash = "sha256-QpngUbEOH6ezPqKGJ5Cgnr/paFloGATlJR4TD4AOadI=";
       };
     in
     ''
diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index c89ece308897..9063aed4059a 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -22,7 +22,7 @@ let
     owner = "ActivityWatch";
     repo = "activitywatch";
     rev = "v${version}";
-    sha256 = "sha256-Z3WAg3b1zN0nS00u0zIose55JXRzQ7X7qy39XMY7Snk=";
+    hash = "sha256-Z3WAg3b1zN0nS00u0zIose55JXRzQ7X7qy39XMY7Snk=";
     fetchSubmodules = true;
   };
 in
diff --git a/pkgs/applications/office/beancount/bean-add.nix b/pkgs/applications/office/beancount/bean-add.nix
index 91ed7e4894ef..a7e1bd2073fb 100644
--- a/pkgs/applications/office/beancount/bean-add.nix
+++ b/pkgs/applications/office/beancount/bean-add.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     owner = "simon-v";
     repo = "bean-add";
     rev = "660c657f295b019d8dbc26375924eb17bf654341";
-    sha256 = "0vzff2hdng8ybwd5frflhxpak0yqg0985p1dy7vpvhr8kbqqzwdz";
+    hash = "sha256-v/GP8Zoow3338S3cghJ42IOpbofUZVcaXx4926Bw7m8=";
   };
 
   propagatedBuildInputs = with python3Packages; [ python ];
diff --git a/pkgs/applications/office/beancount/beancount-ing-diba.nix b/pkgs/applications/office/beancount/beancount-ing-diba.nix
index c5abcf483e4f..7322d97ca9a5 100644
--- a/pkgs/applications/office/beancount/beancount-ing-diba.nix
+++ b/pkgs/applications/office/beancount/beancount-ing-diba.nix
@@ -14,7 +14,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "siddhantgoel";
     repo = "beancount-ing";
     rev = "v${version}";
-    sha256 = "sha256-zjwajl+0ix4wnW0bf4MAuO9Lr9F8sBv87TIL5Ghmlxg=";
+    hash = "sha256-zjwajl+0ix4wnW0bf4MAuO9Lr9F8sBv87TIL5Ghmlxg=";
   };
 
   pyproject = true;
diff --git a/pkgs/applications/office/beancount/beancount_share.nix b/pkgs/applications/office/beancount/beancount_share.nix
index d82dc6aef7c0..56f36672521a 100644
--- a/pkgs/applications/office/beancount/beancount_share.nix
+++ b/pkgs/applications/office/beancount/beancount_share.nix
@@ -14,7 +14,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "akuukis";
     repo = "beancount_share";
     rev = "v${version}";
-    sha256 = "sha256-BW2KEC0pmervT71FBixPcQciEuGcElCd2wW7BZL1xUg=";
+    hash = "sha256-BW2KEC0pmervT71FBixPcQciEuGcElCd2wW7BZL1xUg=";
   };
 
   pyproject = true;
diff --git a/pkgs/applications/office/libreoffice/src-stable/help.nix b/pkgs/applications/office/libreoffice/src-stable/help.nix
index 31a145f1de10..43d9d8620607 100644
--- a/pkgs/applications/office/libreoffice/src-stable/help.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/help.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "0d8fx7n070dn0hh3h6qb9y0k2spcjks1zh3jnj2d1jr7f4dz4hw4";
+  hash = "sha256-hEPyG3Eny9CEtHLAH/SU7GoxgU8LGzggBLaBA+zpDjU=";
   url = "https://download.documentfoundation.org/libreoffice/src/26.8.0/libreoffice-help-26.8.0.3.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-stable/main.nix b/pkgs/applications/office/libreoffice/src-stable/main.nix
index 1d4143bd49ec..ffa4cba76909 100644
--- a/pkgs/applications/office/libreoffice/src-stable/main.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/main.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "154gyq3jmbyygn8d19bw9dphkmvw9yhgy874ficmgaikd4jnw4a2";
+  hash = "sha256-QhFuJWkzqldZdOQg/6BPfNcJb0t8pdCQfd6vKgf2j5Q=";
   url = "https://download.documentfoundation.org/libreoffice/src/26.8.0/libreoffice-26.8.0.3.tar.xz";
 }
diff --git a/pkgs/applications/office/libreoffice/src-stable/translations.nix b/pkgs/applications/office/libreoffice/src-stable/translations.nix
index 1e9c94739626..02a5a953ab3a 100644
--- a/pkgs/applications/office/libreoffice/src-stable/translations.nix
+++ b/pkgs/applications/office/libreoffice/src-stable/translations.nix
@@ -1,5 +1,5 @@
 { fetchurl, ... }:
 fetchurl {
-  sha256 = "1942pxl3ifgaddg2yarbml7yb19q8p6v2a0zn0shg102dzy1j56w";
+  hash = "sha256-3BQZ/G8ChAc1sB8osc1FOIXlD60rKy9ea+q5OGi/gqQ=";
   url = "https://download.documentfoundation.org/libreoffice/src/26.8.0/libreoffice-translations-26.8.0.3.tar.xz";
 }
diff --git a/pkgs/applications/science/electronics/bitscope/packages.nix b/pkgs/applications/science/electronics/bitscope/packages.nix
index 94ab661ee8b9..48ea947336d6 100644
--- a/pkgs/applications/science/electronics/bitscope/packages.nix
+++ b/pkgs/applications/science/electronics/bitscope/packages.nix
@@ -22,7 +22,7 @@ in
 
       src = fetchurl {
         url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "08mc82pjamyyyhh15sagsv0sc7yx5v5n54bg60fpj7v41wdwrzxw";
+        hash = "sha256-vP/MGw9kH3kdMG+RYssu3R+mwdZP6RIg9N5XJa9ArCI=";
       };
     };
 
@@ -41,7 +41,7 @@ in
 
       src = fetchurl {
         url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "00b4gxwz7w6pmfrcz14326b24kl44hp0gzzqcqxwi5vws3f0y49d";
+        hash = "sha256-LREP3NB8l8g7Zvj/By4khE4ilhGDhM+yq9fw83l/ZAE=";
       };
     };
 
@@ -60,7 +60,7 @@ in
 
       src = fetchurl {
         url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "05xr5mnka1v3ibcasg74kmj6nlv1nmn3lca1wv77whkq85cmz0s1";
+        hash = "sha256-QYNfWUF4Qn7O5kExOmy1YVNrZJ3kPK3YimMHNW0tuRc=";
       };
     };
 
@@ -79,7 +79,7 @@ in
 
       src = fetchurl {
         url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "0fc6crfkprj78dxxhvhbn1dx1db5chm0cpwlqpqv8sz6whp12mcj";
+        hash = "sha256-klURLuTma7TxxZRfBipkZbXQW7ALbth7Q0fmO11mhjk=";
       };
     };
 
@@ -98,7 +98,7 @@ in
 
       src = fetchurl {
         url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "0lkb7z9gfkiyxdwh4dq1zxfls8gzdw0na1vrrbgnxfg3klv4xns3";
+        hash = "sha256-Q9tONp3juW7fynkHZQFv/yFNXf8BNwJ56z5O99I/a1I=";
       };
     };
 
@@ -117,7 +117,7 @@ in
 
       src = fetchurl {
         url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "0nirbci6ymhk4h4bck2s4wbsl5r9yndk2jvvv72zwkg21248mnbp";
+        hash = "sha256-d9mKiAjiTf7F2XtLMZv1KReqFydaTLYIJBNWbyJbOVo=";
       };
     };
 
@@ -139,7 +139,7 @@ in
 
       src = fetchurl {
         url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "1ybjfbh3narn29ll4nci4b7rnxy0hj3wdfm4v8c6pjr8pfvv9spy";
+        hash = "sha256-/uq0t7soy2sY2qS6xoeEwHebzyKRWUJpEjYrO+Bycvk=";
       };
     };
 
@@ -158,7 +158,7 @@ in
 
       src = fetchurl {
         url = "http://bitscope.com/download/files/${toolName}_${version}_amd64.deb";
-        sha256 = "1079n7msq6ks0n4aasx40rd4q99w8j9hcsaci71nd2im2jvjpw9a";
+        hash = "sha256-KvErtxQ1imbDiUxpBpNEPCVMWgaka6WIBXoarOux6YA=";
       };
     };
 }
diff --git a/pkgs/applications/science/logic/ekrhyper/default.nix b/pkgs/applications/science/logic/ekrhyper/default.nix
index f515e5c9f3af..fcf4d6776370 100644
--- a/pkgs/applications/science/logic/ekrhyper/default.nix
+++ b/pkgs/applications/science/logic/ekrhyper/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "http://userpages.uni-koblenz.de/~bpelzer/ekrhyper/ekrh_${version}.tar.gz";
-    sha256 = "sha256-fEe0DIMGj7wO+79/BZf45kykgyTXpbZJsyFSt31XqpM=";
+    hash = "sha256-fEe0DIMGj7wO+79/BZf45kykgyTXpbZJsyFSt31XqpM=";
   };
 
   strictDeps = true;
diff --git a/pkgs/applications/science/logic/leo2/default.nix b/pkgs/applications/science/logic/leo2/default.nix
index 7d478ad0b527..cdd3e27acaed 100644
--- a/pkgs/applications/science/logic/leo2/default.nix
+++ b/pkgs/applications/science/logic/leo2/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://page.mi.fu-berlin.de/cbenzmueller/leo/leo2_v${version}.tgz";
-    sha256 = "sha256:1b2q7vsz6s9ighypsigqjm1mzjiq3xgnz5id5ssb4rh9zm190r82";
+    hash = "sha256-AmWQQv0JZrK0Li2Wb18fOMpfQ5X4RX09fDFp8/U+WKw=";
   };
 
   strictDeps = true;
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
       url = "https://github.com/niklasso/minisat/commit/7eb6015313561a2586032574788fcb133eeaa19f.patch";
       stripLen = 1;
       extraPrefix = "lib/";
-      sha256 = "sha256:01ln7hi6nvvkqkhn9hciqizizz5qspvqffgksvgmzn9x7kdd9pnh";
+      hash = "sha256-0N7U2jw92V/f1vM5h/fVuPwff8SRwWThxHNvayI8lgY=";
     })
   ];
 
diff --git a/pkgs/applications/science/logic/tlaplus/tlaps.nix b/pkgs/applications/science/logic/tlaplus/tlaps.nix
index acf4903a4787..d96e446a846d 100644
--- a/pkgs/applications/science/logic/tlaplus/tlaps.nix
+++ b/pkgs/applications/science/logic/tlaplus/tlaps.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   version = "1.4.5";
   src = fetchurl {
     url = "https://tla.msr-inria.inria.fr/tlaps/dist/${version}/tlaps-${version}.tar.gz";
-    sha256 = "c296998acd14d5b93a8d5be7ee178007ef179957465966576bda26944b1b7fca";
+    hash = "sha256-wpaZis0U1bk6jVvn7heAB+8XmVdGWWZXa9omlEsbf8o=";
   };
 
   strictDeps = true;
diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
index 3aba254a69e2..848a5f034b87 100644
--- a/pkgs/applications/science/machine-learning/openbugs/default.nix
+++ b/pkgs/applications/science/machine-learning/openbugs/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     owner = "jsta";
     repo = "openbugs";
     rev = "cd921342ba13ee89ee60f9aebd2e96c42bd59ae3";
-    sha256 = "sha256-11LrScN1kvtq0Fo7RWGjbQO0U5b5brCbipl5pdZnrFs=";
+    hash = "sha256-11LrScN1kvtq0Fo7RWGjbQO0U5b5brCbipl5pdZnrFs=";
   };
 
   meta = {
diff --git a/pkgs/applications/science/math/glsurf/default.nix b/pkgs/applications/science/math/glsurf/default.nix
index 88c278dfd627..6852238042fa 100644
--- a/pkgs/applications/science/math/glsurf/default.nix
+++ b/pkgs/applications/science/math/glsurf/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://raffalli.eu/~christophe/glsurf/glsurf-${version}.tar.gz";
-    sha256 = "0w8xxfnw2snflz8wdr2ca9f5g91w5vbyp1hwlx1v7vg83d4bwqs7";
+    hash = "sha256-R2O+SBvo7bNDpxyG69cuPKRXXFJM5MbRp85qwa3rHXE=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/video/vdr/epgsearch/default.nix b/pkgs/applications/video/vdr/epgsearch/default.nix
index 33f029bdba3d..00ab25f0aab1 100644
--- a/pkgs/applications/video/vdr/epgsearch/default.nix
+++ b/pkgs/applications/video/vdr/epgsearch/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     repo = "vdr-plugin-epgsearch";
     owner = "vdr-projects";
-    sha256 = "sha256-+csxlLBSIKiYIjgEPj0IUP8wZX9zuOM26cgA99uZ3EA=";
+    hash = "sha256-+csxlLBSIKiYIjgEPj0IUP8wZX9zuOM26cgA99uZ3EA=";
     rev = "v${version}";
   };
 
diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index 12f59e05d2ea..62f394c3bee3 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -54,7 +54,7 @@ in
       repo = "vdr-plugin-vnsiserver";
       owner = "vdr-projects";
       rev = version;
-      sha256 = "sha256-EFPY1Pt79reL05Tdu14HYE9E+CnT9mdUYifGzTsNpMA=";
+      hash = "sha256-EFPY1Pt79reL05Tdu14HYE9E+CnT9mdUYifGzTsNpMA=";
     };
 
     meta = {
@@ -75,7 +75,7 @@ in
       repo = "vdr-plugin-text2skin";
       owner = "vdr-projects";
       rev = "8f7954da2488ced734c30e7c2704b92a44e6e1ad";
-      sha256 = "19hkwmaw6nwak38bv6cm2vcjjkf4w5yjyxb98qq6zfjjh5wq54aa";
+      hash = "sha256-SpGCeYFSum8wRml1L33hxE0p2RaVmb3QmIpbw1XlE6Y=";
     };
 
     buildInputs = [
diff --git a/pkgs/applications/video/vdr/softhddevice/default.nix b/pkgs/applications/video/vdr/softhddevice/default.nix
index 47332670d014..5a590e1e5600 100644
--- a/pkgs/applications/video/vdr/softhddevice/default.nix
+++ b/pkgs/applications/video/vdr/softhddevice/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "ua0lnj";
     repo = "vdr-plugin-softhddevice";
-    sha256 = "sha256-vicHneEZZHTraffUek77QDZdv/xZGzN102nbr1Bkfzo=";
+    hash = "sha256-vicHneEZZHTraffUek77QDZdv/xZGzN102nbr1Bkfzo=";
     rev = "v${version}";
   };
 
diff --git a/pkgs/applications/video/vdr/streamdev/default.nix b/pkgs/applications/video/vdr/streamdev/default.nix
index e4bca26143bb..de1180a6d420 100644
--- a/pkgs/applications/video/vdr/streamdev/default.nix
+++ b/pkgs/applications/video/vdr/streamdev/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "vdr-projects";
     repo = "vdr-plugin-streamdev";
     rev = version;
-    sha256 = "sha256-l+0JHjzuCx/UDbrDz+PSarG6IIwlUcPTgXUDypM4tds=";
+    hash = "sha256-l+0JHjzuCx/UDbrDz+PSarG6IIwlUcPTgXUDypM4tds=";
   };
 
   # configure don't accept argument --prefix
diff --git a/pkgs/applications/video/vdr/xineliboutput/default.nix b/pkgs/applications/video/vdr/xineliboutput/default.nix
index 65ee991e2b2f..9b31f6676232 100644
--- a/pkgs/applications/video/vdr/xineliboutput/default.nix
+++ b/pkgs/applications/video/vdr/xineliboutput/default.nix
@@ -29,7 +29,7 @@ let
 
     src = fetchurl {
       url = "mirror://sourceforge/project/xineliboutput/xineliboutput/${pname}-${version}/${pname}-${version}.tgz";
-      sha256 = "sha256-GnTaGaIbBufZP2npa9mAbrO1ccMf1RzhbvjrWhKBTjg=";
+      hash = "sha256-GnTaGaIbBufZP2npa9mAbrO1ccMf1RzhbvjrWhKBTjg=";
     };
 
     postPatch = ''
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix
index faa974be39db..2a091f6c4f9d 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions-iso/default.nix
@@ -5,7 +5,7 @@
 }:
 fetchurl {
   url = "http://download.virtualbox.org/virtualbox/${virtualboxVersion}/VBoxGuestAdditions_${virtualboxVersion}.iso";
-  sha256 = "4c6ba898e37b307cf9088be8ff480d9aec13bb0e395aaf31c78d564bb35916e7";
+  hash = "sha256-TGuomON7MHz5CIvo/0gNmuwTuw45Wq8xx41WS7NZFuc=";
   meta = {
     description = "Guest additions ISO for VirtualBox";
     longDescription = ''
diff --git a/pkgs/applications/window-managers/2bwm/default.nix b/pkgs/applications/window-managers/2bwm/default.nix
index cedbe5710a8c..3290ce71f532 100644
--- a/pkgs/applications/window-managers/2bwm/default.nix
+++ b/pkgs/applications/window-managers/2bwm/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     owner = "venam";
     repo = "2bwm";
     rev = "v${version}";
-    sha256 = "1xwib612ahv4rg9yl5injck89dlpyp5475xqgag0ydfd0r4sfld7";
+    hash = "sha256-p1GnSQbNNQ+eeriXQ8r1l7aEJpM2FurTy2RDJYJZkfc=";
   };
 
   # Allow users set their own list of patches
