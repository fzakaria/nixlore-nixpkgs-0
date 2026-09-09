From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] notonoto: deduplicate package variants
Date: Wed, 09 Sep 2026 16:17:00 +0000
Message-ID: <561650.patch.6c4146600cb8@nixpkgs.nixlore.dev>
In-Reply-To: <561650@nixpkgs.nixlore.dev>
References: <561650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561650/commits/6c4146600cb8fc52e8e056237142bba9710efbb2
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notonoto-35/package.nix       | 66 -------------------
 pkgs/by-name/no/notonoto-console/package.nix  | 66 -------------------
 pkgs/by-name/no/notonoto-hs-35/package.nix    | 66 -------------------
 .../no/notonoto-hs-console/package.nix        | 66 -------------------
 pkgs/by-name/no/notonoto-hs/package.nix       | 66 -------------------
 pkgs/by-name/no/notonoto/package.nix          | 23 +++++--
 pkgs/top-level/all-packages.nix               | 22 +++++++
 7 files changed, 39 insertions(+), 336 deletions(-)
 delete mode 100644 pkgs/by-name/no/notonoto-35/package.nix
 delete mode 100644 pkgs/by-name/no/notonoto-console/package.nix
 delete mode 100644 pkgs/by-name/no/notonoto-hs-35/package.nix
 delete mode 100644 pkgs/by-name/no/notonoto-hs-console/package.nix
 delete mode 100644 pkgs/by-name/no/notonoto-hs/package.nix

diff --git a/pkgs/by-name/no/notonoto-35/package.nix b/pkgs/by-name/no/notonoto-35/package.nix
deleted file mode 100644
index 3b34c14628cc..000000000000
--- a/pkgs/by-name/no/notonoto-35/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenvNoCC,
-  fontforge,
-  python3,
-}:
-
-let
-  python3' = python3.withPackages (
-    ps: with ps; [
-      fonttools
-      ttfautohint-py
-    ]
-  );
-in
-
-stdenvNoCC.mkDerivation rec {
-  pname = "notonoto-35";
-  version = "0.0.3";
-
-  src = fetchFromGitHub {
-    owner = "yuru7";
-    repo = "NOTONOTO";
-    tag = "v${version}";
-    hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
-  };
-
-  # ttfautohint: unrecognized option '--epoch'
-  postPatch = ''
-    substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
-      --replace-fail 'fix_cmap_table(xml, style, variant)' \
-                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
-  '';
-
-  nativeBuildInputs = [
-    fontforge
-    python3'
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    fontforge --script fontforge_script.py --35
-    python3 ./fonttools_script.py
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 build/*.ttf -t $out/share/fonts/truetype/notonoto-35
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Programming font that combines Noto Sans Mono and Noto Sans JP";
-    homepage = "https://github.com/yuru7/NOTONOTO";
-    license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ genga898 ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/no/notonoto-console/package.nix b/pkgs/by-name/no/notonoto-console/package.nix
deleted file mode 100644
index 2ef29bc61a58..000000000000
--- a/pkgs/by-name/no/notonoto-console/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenvNoCC,
-  fontforge,
-  python3,
-}:
-
-let
-  python3' = python3.withPackages (
-    ps: with ps; [
-      fonttools
-      ttfautohint-py
-    ]
-  );
-in
-
-stdenvNoCC.mkDerivation rec {
-  pname = "notonoto-console";
-  version = "0.0.3";
-
-  src = fetchFromGitHub {
-    owner = "yuru7";
-    repo = "NOTONOTO";
-    tag = "v${version}";
-    hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
-  };
-
-  # ttfautohint: unrecognized option '--epoch'
-  postPatch = ''
-    substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
-      --replace-fail 'fix_cmap_table(xml, style, variant)' \
-                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
-  '';
-
-  nativeBuildInputs = [
-    fontforge
-    python3'
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    fontforge --script fontforge_script.py --console
-    python3 ./fonttools_script.py
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 build/*.ttf -t $out/share/fonts/truetype/notonoto-console
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Programming font that combines Noto Sans Mono and Noto Sans JP";
-    homepage = "https://github.com/yuru7/NOTONOTO";
-    license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ genga898 ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/no/notonoto-hs-35/package.nix b/pkgs/by-name/no/notonoto-hs-35/package.nix
deleted file mode 100644
index 4385c75544d9..000000000000
--- a/pkgs/by-name/no/notonoto-hs-35/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenvNoCC,
-  fontforge,
-  python3,
-}:
-
-let
-  python3' = python3.withPackages (
-    ps: with ps; [
-      fonttools
-      ttfautohint-py
-    ]
-  );
-in
-
-stdenvNoCC.mkDerivation rec {
-  pname = "notonoto-hs-35";
-  version = "0.0.3";
-
-  src = fetchFromGitHub {
-    owner = "yuru7";
-    repo = "NOTONOTO";
-    tag = "v${version}";
-    hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
-  };
-
-  # ttfautohint: unrecognized option '--epoch'
-  postPatch = ''
-    substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
-      --replace-fail 'fix_cmap_table(xml, style, variant)' \
-                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
-  '';
-
-  nativeBuildInputs = [
-    fontforge
-    python3'
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    fontforge --script fontforge_script.py --hidden-zenkaku-space --35
-    python3 ./fonttools_script.py
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 build/*.ttf -t $out/share/fonts/truetype/notonoto-hs-35
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Programming font that combines Noto Sans Mono and Noto Sans JP";
-    homepage = "https://github.com/yuru7/NOTONOTO";
-    license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ genga898 ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/no/notonoto-hs-console/package.nix b/pkgs/by-name/no/notonoto-hs-console/package.nix
deleted file mode 100644
index 214ab47ea9ae..000000000000
--- a/pkgs/by-name/no/notonoto-hs-console/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenvNoCC,
-  fontforge,
-  python3,
-}:
-
-let
-  python3' = python3.withPackages (
-    ps: with ps; [
-      fonttools
-      ttfautohint-py
-    ]
-  );
-in
-
-stdenvNoCC.mkDerivation rec {
-  pname = "notonoto-hs-console";
-  version = "0.0.3";
-
-  src = fetchFromGitHub {
-    owner = "yuru7";
-    repo = "NOTONOTO";
-    tag = "v${version}";
-    hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
-  };
-
-  # ttfautohint: unrecognized option '--epoch'
-  postPatch = ''
-    substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
-      --replace-fail 'fix_cmap_table(xml, style, variant)' \
-                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
-  '';
-
-  nativeBuildInputs = [
-    fontforge
-    python3'
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    fontforge --script fontforge_script.py --hidden-zenkaku-space --console
-    python3 ./fonttools_script.py
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 build/*.ttf -t $out/share/fonts/truetype/notonoto-hs-console
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Programming font that combines Noto Sans Mono and Noto Sans JP";
-    homepage = "https://github.com/yuru7/NOTONOTO";
-    license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ genga898 ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/no/notonoto-hs/package.nix b/pkgs/by-name/no/notonoto-hs/package.nix
deleted file mode 100644
index e06dd3049c69..000000000000
--- a/pkgs/by-name/no/notonoto-hs/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenvNoCC,
-  fontforge,
-  python3,
-}:
-
-let
-  python3' = python3.withPackages (
-    ps: with ps; [
-      fonttools
-      ttfautohint-py
-    ]
-  );
-in
-
-stdenvNoCC.mkDerivation rec {
-  pname = "notonoto-hs";
-  version = "0.0.3";
-
-  src = fetchFromGitHub {
-    owner = "yuru7";
-    repo = "NOTONOTO";
-    tag = "v${version}";
-    hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
-  };
-
-  # ttfautohint: unrecognized option '--epoch'
-  postPatch = ''
-    substituteInPlace fonttools_script.py \
-      --replace-fail 'print("exec hinting", options_)' 'options_.pop("epoch", None)' \
-      --replace-fail 'fix_cmap_table(xml, style, variant)' \
-                     'pass  # FontTools >= 4.58.1 already preserves cmap format 14'
-  '';
-
-  nativeBuildInputs = [
-    fontforge
-    python3'
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    fontforge --script fontforge_script.py --hidden-zenkaku-space
-    python3 ./fonttools_script.py
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 build/*.ttf -t $out/share/fonts/truetype/notonoto-hs
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Programming font that combines Noto Sans Mono and Noto Sans JP";
-    homepage = "https://github.com/yuru7/NOTONOTO";
-    license = lib.licenses.ofl;
-    maintainers = with lib.maintainers; [ genga898 ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/no/notonoto/package.nix b/pkgs/by-name/no/notonoto/package.nix
index 5c761b9cf50c..b4930edd711d 100644
--- a/pkgs/by-name/no/notonoto/package.nix
+++ b/pkgs/by-name/no/notonoto/package.nix
@@ -4,6 +4,9 @@
   stdenvNoCC,
   fontforge,
   python3,
+  width35 ? false,
+  console ? false,
+  hideZenkakuSpace ? false,
 }:
 
 let
@@ -13,16 +16,24 @@ let
       ttfautohint-py
     ]
   );
+  fontforgeArgs =
+    lib.optional width35 "--35"
+    ++ lib.optional console "--console"
+    ++ lib.optional hideZenkakuSpace "--hidden-zenkaku-space";
 in
 
-stdenvNoCC.mkDerivation rec {
-  pname = "notonoto";
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname =
+    "notonoto"
+    + lib.optionalString hideZenkakuSpace "-hs"
+    + lib.optionalString width35 "-35"
+    + lib.optionalString console "-console";
   version = "0.0.3";
 
   src = fetchFromGitHub {
     owner = "yuru7";
     repo = "NOTONOTO";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
   };
 
@@ -42,7 +53,7 @@ stdenvNoCC.mkDerivation rec {
   buildPhase = ''
     runHook preBuild
 
-    fontforge --script fontforge_script.py
+    fontforge --script fontforge_script.py ${lib.escapeShellArgs fontforgeArgs}
     python3 ./fonttools_script.py
 
     runHook postBuild
@@ -51,7 +62,7 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dm444 build/*.ttf -t $out/share/fonts/truetype/notonoto
+    install -Dm444 build/*.ttf -t $out/share/fonts/truetype/${finalAttrs.pname}
 
     runHook postInstall
   '';
@@ -63,4 +74,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = with lib.maintainers; [ genga898 ];
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15f258673510..11ea4755fe17 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8174,6 +8174,28 @@ with pkgs;
     '';
   };
 
+  notonoto-35 = notonoto.override {
+    width35 = true;
+  };
+
+  notonoto-console = notonoto.override {
+    console = true;
+  };
+
+  notonoto-hs = notonoto.override {
+    hideZenkakuSpace = true;
+  };
+
+  notonoto-hs-35 = notonoto.override {
+    width35 = true;
+    hideZenkakuSpace = true;
+  };
+
+  notonoto-hs-console = notonoto.override {
+    console = true;
+    hideZenkakuSpace = true;
+  };
+
   openmoji-color = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf_colr_0" ]; };
 
   openmoji-black = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf" ]; };
