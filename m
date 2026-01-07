From: "l1npengtul" <l1npengtul@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plugdata: fix on gcc15+
Date: Wed, 07 Jan 2026 18:06:25 +0000
Message-ID: <477821.patch.ac9f73b01a28@nixpkgs.nixlore.dev>
In-Reply-To: <477821@nixpkgs.nixlore.dev>
References: <477821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477821/commits/ac9f73b01a28a0814bfc387d6664a8e5853c2491
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plugdata/fix-fiddle.patch | 141 ++++++++++++++++++++++
 pkgs/by-name/pl/plugdata/package.nix      |   4 +
 pkgs/by-name/sp/spice-oss/package.nix     | 121 +++++++++++++++++++
 3 files changed, 266 insertions(+)
 create mode 100644 pkgs/by-name/pl/plugdata/fix-fiddle.patch
 create mode 100644 pkgs/by-name/sp/spice-oss/package.nix

diff --git a/pkgs/by-name/pl/plugdata/fix-fiddle.patch b/pkgs/by-name/pl/plugdata/fix-fiddle.patch
new file mode 100644
index 000000000000..e1b61e519b87
--- /dev/null
+++ b/pkgs/by-name/pl/plugdata/fix-fiddle.patch
@@ -0,0 +1,141 @@
+--- a/Libraries/pure-data/extra/fiddle~/fiddle~.c
++++ b/Libraries/pure-data/extra/fiddle~/fiddle~.c
+@@ -34,16 +34,9 @@
+ #pragma warning (disable: 4305 4244)
+ #endif
+ 
+-/* this #ifdef does nothing, but its there... */
+-#ifdef _WIN32
+-#define flog log
+-#define fexp exp
+-#define fsqrt sqrt
+-#else
+-#define flog log
+-#define fexp exp
+-#define fsqrt sqrt
+-#endif
++#define LOG  log
++#define EXP  exp
++#define SQRT sqrt
+ 
+ char fiddle_version[] = "fiddle version 1.1 TEST4";
+ 
+@@ -101,12 +94,6 @@ static fts_symbol_t *dsp_symbol = 0;
+ #include "m_pd.h"
+ #endif /* PD */
+ 
+-#ifdef MSP
+-#define flog log
+-#define fexp exp
+-#define fsqrt sqrt
+-#endif /* MSP */
+-
+ #ifdef MSP
+ #include "ext.h"
+ #include "z_dsp.h"
+@@ -473,7 +460,7 @@ void sigfiddle_doit(t_sigfiddle *x)
+         fp1[1] = 0.7071f * (im - re);
+         fp1[4] = fp2[0] + fp3[1];
+         fp1[5] = fp2[1] - fp3[0];
+-        
++
+         fp1 += 8, fp2 += 2, fp3 += 2;
+         re= FILT1 * ( fp2[ -2] -fp2[ 1]  -fp3[ -2] +fp3[ 1]) +
+             FILT2 * ( fp2[ -3] -fp2[ 2]  -fp3[ -3] +fp3[ 2]) +
+@@ -491,7 +478,7 @@ void sigfiddle_doit(t_sigfiddle *x)
+         fp1[1] = 0.7071f * (im - re);
+         fp1[4] = fp2[0] - fp3[1];
+         fp1[5] = fp2[1] + fp3[0];
+-        
++
+         fp1 += 8, fp2 += 2, fp3 += 2;
+     }
+ #if 0
+@@ -519,7 +506,7 @@ void sigfiddle_doit(t_sigfiddle *x)
+     if (total_power > 1e-9f)
+     {
+         total_db = (100.f - DBFUDGE) + LOGTODB * log(total_power/n);
+-        total_loudness = fsqrt(fsqrt(total_power));
++        total_loudness = SQRT(SQRT(total_power));
+         if (total_db < 0) total_db = 0;
+     }
+     else total_db = total_loudness = 0;
+@@ -557,7 +544,7 @@ void sigfiddle_doit(t_sigfiddle *x)
+     {
+         t_float height = fp[2], h1 = fp[-2], h2 = fp[6];
+         t_float totalfreq, pfreq, f1, f2, m, var, stdev;
+-        
++
+         if (height < h1 || height < h2 ||
+             h1 < 0.00001f*total_power || h2 < 0.00001f*total_power)
+                 continue;
+@@ -589,7 +576,7 @@ void sigfiddle_doit(t_sigfiddle *x)
+ #endif
+             continue;
+         }
+-        stdev = fsqrt(var);
++        stdev = SQRT(var);
+         if (totalfreq < 4)
+         {
+             if (x->x_nprint) post("oops: was %d,  freq %f, m %f, stdev %f h %f",
+@@ -599,7 +586,7 @@ void sigfiddle_doit(t_sigfiddle *x)
+         pk1->p_width = stdev;
+ 
+         pk1->p_pow = height;
+-        pk1->p_loudness = fsqrt(fsqrt(height));
++        pk1->p_loudness = SQRT(SQRT(height));
+         pk1->p_fp = fp;
+         pk1->p_freq = totalfreq;
+         npeak++;
+@@ -637,7 +624,7 @@ void sigfiddle_doit(t_sigfiddle *x)
+     for (i = 0, fp1 = histogram; i < maxbin; i++) *fp1++ = 0;
+     for (i = 0, pk1 = peaklist; i < npeak; i++, pk1++)
+     {
+-        t_float pit = BPERO_OVER_LOG2 * flog(pk1->p_freq) - 96.0;
++        t_float pit = BPERO_OVER_LOG2 * LOG(pk1->p_freq) - 96.0;
+         t_float binbandwidth = FACTORTOBINS * pk1->p_width/pk1->p_freq;
+         t_float putbandwidth = (binbandwidth < 2 ? 2 : binbandwidth);
+         t_float weightbandwidth = (binbandwidth < 1.0 ? 1.0 : binbandwidth);
+@@ -767,7 +754,7 @@ void sigfiddle_doit(t_sigfiddle *x)
+         t_float cumpow = 0, cumstrength = 0, freqnum = 0, freqden = 0;
+         int npartials = 0,  nbelow8 = 0;
+             /* guessed-at frequency in bins */
+-        t_float putfreq = fexp((1.0 / BPERO_OVER_LOG2) *
++        t_float putfreq = EXP((1.0 / BPERO_OVER_LOG2) *
+             (histvec[i].h_index + 96.0f));
+         for (j = 0; j < npeak; j++)
+         {
+@@ -788,12 +775,12 @@ void sigfiddle_doit(t_sigfiddle *x)
+                 npartials++;
+                 if (pnum < 8) nbelow8++;
+                 cumpow += peaklist[j].p_pow;
+-                cumstrength += fsqrt(fsqrt(peaklist[j].p_pow));
++                cumstrength += SQRT(SQRT(peaklist[j].p_pow));
+                 stdev = (peaklist[j].p_width > MINBW ?
+                     peaklist[j].p_width : MINBW);
+                 weight = 1.0f / ((stdev*fipnum) * (stdev*fipnum));
+                 freqden += weight;
+-                freqnum += weight * peaklist[j].p_freq/fipnum;          
++                freqnum += weight * peaklist[j].p_freq/fipnum;
+ #if 1
+                 if (x->x_nprint)
+                 {
+@@ -1710,7 +1697,7 @@ void sigfiddle_tick(t_sigfiddle *x)     /* callback function for the clock MSP*/
+         if (ph->h_pitch) outlet_float(x->x_noteout, ph->h_pitch);
+ }
+ 
+-void sigfiddle_bang(t_sigfiddle *x)             
++void sigfiddle_bang(t_sigfiddle *x)
+ {
+     int i;
+     t_pitchhist *ph;
+@@ -1827,7 +1814,7 @@ void msp_fft(t_float *buf, long np, long inv)
+         // a more ambitious person would either do an in-place conversion
+         // or rewrite the fft algorithm
+         */
+-    
++
+         real = rp = msp_ffttemp;
+         imag = ip = real + MAXPOINTS;
+         src = buf;
+
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index 3d35d5e0dba7..d9acd265f770 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -113,6 +113,10 @@ stdenv.mkDerivation {
     ]
   );
 
+  patches = [
+    ./fix-fiddle.patch
+  ];
+
   preBuild = ''
     # fix LV2 build
     HOME=$(mktemp -d)
diff --git a/pkgs/by-name/sp/spice-oss/package.nix b/pkgs/by-name/sp/spice-oss/package.nix
new file mode 100644
index 000000000000..c24f0ea68a8f
--- /dev/null
+++ b/pkgs/by-name/sp/spice-oss/package.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  freetype,
+  webkitgtk_4_1,
+  zenity,
+  curl,
+  xorg,
+  python3,
+  libsysprof-capture,
+  pcre2,
+  util-linux,
+  libselinux,
+  libsepol,
+  libthai,
+  libxkbcommon,
+  libdatrie,
+  libepoxy,
+  libGL,
+  libjack2,
+  lerc,
+  sqlite,
+  expat,
+  makeWrapper,
+  nix-update-script,
+}:
+let
+  version = "1.0.0";
+in
+stdenv.mkDerivation {
+  pname = "spice-oss";
+  inherit version;
+
+  src = fetchFromGitHub {
+      owner = "DatanoiseTV";
+      repo = "spice-oss";
+      rev = "5fba7517263343d5e296f0a329507add1118046f";
+      hash = "sha256-NUd58Y2RdpdGnddTyqiv/qCAtKbeL+IXt+5hVzITsq8=";
+      fetchSubmodules =  true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    curl
+    freetype
+    webkitgtk_4_1
+    xorg.libX11
+    xorg.libXcursor
+    xorg.libXext
+    xorg.libXinerama
+    xorg.libXrender
+    xorg.libXrandr
+    xorg.libXdmcp
+    xorg.libXtst
+    xorg.xvfb
+    libsysprof-capture
+    pcre2
+    util-linux
+    libGL
+    libselinux
+    libsepol
+    libthai
+    libxkbcommon
+    libdatrie
+    libepoxy
+    lerc
+    libjack2
+    expat
+    sqlite
+  ];
+
+  NIX_LDFLAGS = (
+    toString [
+      "-lX11"
+      "-lXext"
+      "-lXcomposite"
+      "-lXcursor"
+      "-lXinerama"
+      "-lXrandr"
+      "-lXtst"
+      "-lXdmcp"
+    ]
+  );
+
+  preBuild = ''
+    # fix LV2 build
+    HOME=$(mktemp -d)
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin wrapper around Pure Data to allow patching in a wide selection of DAWs";
+    mainProgram = "plugdata";
+    homepage = "https://plugdata.org/";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [
+      lib.maintainers.PowerUser64
+      lib.maintainers.l1npengtul
+    ];
+  };
+}
