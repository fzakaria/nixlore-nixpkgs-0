From: "Muhammad Talal Anwar" <noreply@talal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tex-gyre: ~2.004 -> 2.609
Date: Thu, 29 Oct 2026 21:52:33 +0000
Message-ID: <580699.patch.40af20625879@nixpkgs.nixlore.dev>
In-Reply-To: <580699@nixpkgs.nixlore.dev>
References: <580699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580699/commits/40af20625879e320df4b6948ec9855bc43372761
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/tex-gyre/default.nix | 90 +++++++---------------------
 1 file changed, 21 insertions(+), 69 deletions(-)

diff --git a/pkgs/data/fonts/tex-gyre/default.nix b/pkgs/data/fonts/tex-gyre/default.nix
index 9b6fd83a85fb..444b58067b82 100644
--- a/pkgs/data/fonts/tex-gyre/default.nix
+++ b/pkgs/data/fonts/tex-gyre/default.nix
@@ -1,41 +1,33 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchzip,
 }:
 
 let
   mkVariant =
-    variant:
-    {
-      version,
-      abbreviation,
-      sha256,
-      outputHash,
-    }:
-    stdenv.mkDerivation {
+    variant: hash:
+    stdenvNoCC.mkDerivation {
       pname = "tex-gyre-${variant}";
-      inherit version;
+      version = "2.609";
 
       src = fetchzip {
-        url = "https://www.gust.org.pl/projects/e-foundry/tex-gyre/${variant}/${abbreviation}${version}otf.zip";
+        url = "https://www.gust.org.pl/projects/e-foundry/tex-gyre/${variant}/tg_${variant}-otf-2_609-31_03_2026.zip";
         stripRoot = false;
-        inherit sha256;
+        inherit hash;
       };
 
       installPhase = ''
-        mkdir -p $out/share/fonts/opentype/
-        # Pagella & Adventor are not flat archives
-        test -d "${abbreviation}${version}otf" && cd "${abbreviation}${version}otf"
-        cp -v *.otf $out/share/fonts/opentype/
-      '';
+        runHook preInstall
+
+        install -Dm644 -t $out/share/fonts/opentype *.otf
 
-      outputHashAlgo = "sha256";
-      outputHashMode = "recursive";
-      inherit outputHash;
+        runHook postInstall
+      '';
 
       meta = {
-        homepage = "http://www.gust.org.pl/projects/e-foundry/tex-gyre";
+        description = "TeX Gyre ${variant} font family";
+        homepage = "https://www.gust.org.pl/projects/e-foundry/tex-gyre";
         # "The TeX Gyre fonts are licensed under the GUST Font License (GFL),
         # which is a free license, legally equivalent to the LaTeX Project Public
         # License (LPPL), version 1.3c or later." - GUST website
@@ -46,52 +38,12 @@ let
     };
 in
 lib.mapAttrs mkVariant {
-  adventor = {
-    version = "2_501";
-    sha256 = "0qjg3x0adfppyx3x33cm07ww9i9sl88xaq07m7wfip8rmyp567fn";
-    outputHash = "117h6f02m1r54b4f1a98q5kkjchl5pv9ibm1jla6xrzhk2pchb27";
-    abbreviation = "qag";
-  };
-  bonum = {
-    version = "2.004";
-    sha256 = "0qbrs98knx4h0b297c5n3vav4mkal1a95ai2dzmdc10pghfzl8vv";
-    outputHash = "0bid8gzwz50ylmm8jyqf9s4nfvy6cp1x34wbyrh4gyk1ki6hf3z1";
-    abbreviation = "qbk";
-  };
-  chorus = {
-    version = "2.003";
-    sha256 = "1b0zak27fzmapwbf2jasvsd95vhnqyc92n985d1lc1ivwja1zgfa";
-    outputHash = "0fqifd45c1ys6y98b66lmldfbv7wjb2414fs9swicv4n7xvl3cp1";
-    abbreviation = "qzc";
-  };
-  cursor = {
-    version = "2.004";
-    sha256 = "0ck3jm33bk2xsxp5d2irzd3j24zb49f0gnjvd1nikg1ivk8w85ng";
-    outputHash = "0i76835xqlkrnlx303mx63m0f4899j056c2ag2fl6p9qk8s4rskp";
-    abbreviation = "qcr";
-  };
-  heros = {
-    version = "2.004";
-    sha256 = "1fj2srxxf6ap913y5yd3dn4jzg828j7381gifs39nm5lnzmgw78y";
-    outputHash = "16y76ab46fxm9k8wfmwx4w0cl96yrmjywz587lyr08s0agp1v3kf";
-    abbreviation = "qhv";
-  };
-  pagella = {
-    version = "2_501";
-    sha256 = "1kccaxs3vk93la2pz4nv05hx1x3diyla49cz4l33zifdcp2zgg9d";
-    outputHash = "1nnjsgplimh29502pkd19rvfg93x31svxxmx4x7h51njrx1j8qa8";
-    abbreviation = "qpl";
-  };
-  schola = {
-    version = "2.005";
-    sha256 = "05z3gk4mm0sa7wwjcv31j2xlzqhwhcncpamn0kn9y0221cdknyp8";
-    outputHash = "1yqq1ngcylhldrh1v35l439k72szq9m4gx6g0wh235fk65chb2bm";
-    abbreviation = "qcs";
-  };
-  termes = {
-    version = "2.004";
-    sha256 = "1aq3yqbgkc3z20dkcqyhicsyq0afbgg4l397z96sd8a16jyz2x8k";
-    outputHash = "1igw821m601h8937pix6yish4d8fxmz3h4j9hripf41bxsiafzzg";
-    abbreviation = "qtm";
-  };
+  adventor = "sha256-NNxrd+7czGyWfiPOnG+6OLykmxUmfE5kTvGU9/TUdBY=";
+  bonum = "sha256-J9BOJislEgruCfQmzzV+92dmTFpTiIS6UBr53+yTUf4=";
+  chorus = "sha256-JCH3+RczjTndZD3dPLDPb4Y4ksbGXz0Dcsixrv8rR30=";
+  cursor = "sha256-QCqVa6qn8EFCjM7Tgcmp5REQD+PuW6LVMqGh64DahtU=";
+  heros = "sha256-vV2C4jYldzX8qQ+9jxvSNn4teZgU6K4vcDzxwrBGGR8=";
+  pagella = "sha256-p3LuwAZAvLeU48qddzXmU9n48hqR17ssX54MWnK5938=";
+  schola = "sha256-WNgVrFdgx5eA0K1Ej92CqeCAwUgVSfr+530I6XPib8Q=";
+  termes = "sha256-CrEeqsiMKUN8Aw+Ub8+EWnAhcVp9uL0skqLySxyzGYU=";
 }
