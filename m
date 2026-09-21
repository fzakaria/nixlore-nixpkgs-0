From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatext: 1.236.0.5 -> 1.237.1.0
Date: Mon, 21 Sep 2026 01:16:38 +0000
Message-ID: <565387.patch.629cce1f74fd@nixpkgs.nixlore.dev>
In-Reply-To: <565387@nixpkgs.nixlore.dev>
References: <565387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565387/commits/629cce1f74fdd2479bcc440c7bf416d7ea871999
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext/deps.json       |  4 +-
 pkgs/by-name/cu/cudatext/lazarus48.patch | 11 +++++
 pkgs/by-name/cu/cudatext/package.nix     | 51 +++++++++++++-----------
 3 files changed, 41 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/cu/cudatext/lazarus48.patch

diff --git a/pkgs/by-name/cu/cudatext/deps.json b/pkgs/by-name/cu/cudatext/deps.json
index 91fcfcf99d44..7f0253e46747 100644
--- a/pkgs/by-name/cu/cudatext/deps.json
+++ b/pkgs/by-name/cu/cudatext/deps.json
@@ -16,8 +16,8 @@
   },
   "ATSynEdit": {
     "owner": "Alexey-T",
-    "rev": "2026.08.19",
-    "hash": "sha256-fE5OoE69cK+7Ya1JMcDLAPMf+6PZcxjKda9yLGw1MIU="
+    "rev": "2026.10.03",
+    "hash": "sha256-bnIOQoaZQxa0B2Zyxy1B0FYbi8IXb4ja2wPtPIoSjdw="
   },
   "ATSynEdit_Cmp": {
     "owner": "Alexey-T",
diff --git a/pkgs/by-name/cu/cudatext/lazarus48.patch b/pkgs/by-name/cu/cudatext/lazarus48.patch
new file mode 100644
index 000000000000..6c709a107473
--- /dev/null
+++ b/pkgs/by-name/cu/cudatext/lazarus48.patch
@@ -0,0 +1,11 @@
+--- i/ATSynEdit/atsynedit/atsynedit_canvasproc_text_gtk3.pas
++++ w/ATSynEdit/atsynedit/atsynedit_canvasproc_text_gtk3.pas
+@@ -162,7 +162,7 @@ begin
+       cairo_get_font_matrix(ct, @LastFontMatrix);
+ 
+       // Calculate and cache the font baseline.
+-      cairo_font_extents(ct, @extents);
++      cairo_font_extents(Cairo.Pcairo_t(ct), @extents);
+       LastBaseline := Ceil(extents.height - extents.descent);
+     end;
+ 
diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
index bba55695ff54..2e1456def3b6 100644
--- a/pkgs/by-name/cu/cudatext/package.nix
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -42,16 +42,27 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cudatext";
-  version = "1.236.0.5";
+  version = "1.237.1.0";
 
   src = fetchFromGitHub {
     owner = "Alexey-T";
     repo = "CudaText";
     tag = finalAttrs.version;
-    hash = "sha256-DH4X9IsBs4a8tPjDmMgb5xoAmkfP5uBWs1eoKlmq8c4=";
+    hash = "sha256-7u4mddZO5uT64HjbgRrznPkyp/CvPKqFFBgvEEe6vQ0=";
   };
 
-  patches = [ ./proc_globdata.patch ];
+  patches = [
+    ./proc_globdata.patch
+    # https://github.com/Alexey-T/ATSynEdit/issues/388
+    ./lazarus48.patch
+  ];
+
+  prePatch = lib.concatStringsSep "\n" (
+    lib.mapAttrsToList (name: dep: ''
+      cp -r ${dep} ${name}
+      chmod -R +w ${name}
+    '') deps
+  );
 
   postPatch = ''
     substituteInPlace app/proc_globdata.pas \
@@ -88,26 +99,20 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.makeLibraryPath finalAttrs.buildInputs)
   ];
 
-  buildPhase =
-    lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (name: dep: ''
-        cp -r ${dep} ${name}
-      '') deps
-    )
-    + ''
-      lazbuild --lazarusdir=${lazarus}/share/lazarus --pcp=./lazarus --ws=${widgetset} \
-        bgrabitmap/bgrabitmap/bgrabitmappack.lpk \
-        EncConv/encconv/encconv_package.lpk \
-        ATBinHex-Lazarus/atbinhex/atbinhex_package.lpk \
-        ATFlatControls/atflatcontrols/atflatcontrols_package.lpk \
-        ATSynEdit/atsynedit/atsynedit_package.lpk \
-        ATSynEdit_Cmp/atsynedit_cmp/atsynedit_cmp_package.lpk \
-        EControl/econtrol/econtrol_package.lpk \
-        ATSynEdit_Ex/atsynedit_ex/atsynedit_ex_package.lpk \
-        Python-for-Lazarus/python4lazarus/python4lazarus_package.lpk \
-        Emmet-Pascal/emmet/emmet_package.lpk \
-        app/cudatext.lpi
-    '';
+  buildPhase = ''
+    lazbuild --lazarusdir=${lazarus}/share/lazarus --pcp=./lazarus --ws=${widgetset} \
+      bgrabitmap/bgrabitmap/bgrabitmappack.lpk \
+      EncConv/encconv/encconv_package.lpk \
+      ATBinHex-Lazarus/atbinhex/atbinhex_package.lpk \
+      ATFlatControls/atflatcontrols/atflatcontrols_package.lpk \
+      ATSynEdit/atsynedit/atsynedit_package.lpk \
+      ATSynEdit_Cmp/atsynedit_cmp/atsynedit_cmp_package.lpk \
+      EControl/econtrol/econtrol_package.lpk \
+      ATSynEdit_Ex/atsynedit_ex/atsynedit_ex_package.lpk \
+      Python-for-Lazarus/python4lazarus/python4lazarus_package.lpk \
+      Emmet-Pascal/emmet/emmet_package.lpk \
+      app/cudatext.lpi
+  '';
 
   installPhase = ''
     install -Dm755 app/cudatext -t $out/bin
