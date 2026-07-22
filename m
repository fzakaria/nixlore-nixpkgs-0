From: "uaiqop" <wyw03829@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordbook: 0.4.0 -> 1.0.0
Date: Wed, 22 Jul 2026 05:50:54 +0000
Message-ID: <544444.patch.d4aa3b61d14d@nixpkgs.nixlore.dev>
In-Reply-To: <544444@nixpkgs.nixlore.dev>
References: <544444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544444/commits/d4aa3b61d14d7b2686a1573968ac5b151fbc6693
X-GitHub-Login: uaiqop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordbook/package.nix | 74 +++++++++++++++++++++-------
 1 file changed, 55 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/wo/wordbook/package.nix b/pkgs/by-name/wo/wordbook/package.nix
index 06ab4d66f9b0..b8c19c674cef 100644
--- a/pkgs/by-name/wo/wordbook/package.nix
+++ b/pkgs/by-name/wo/wordbook/package.nix
@@ -1,30 +1,49 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
-  python3,
   meson,
   ninja,
   pkg-config,
   libadwaita,
-  espeak-ng,
   gobject-introspection,
   wrapGAppsHook4,
   appstream-glib,
   desktop-file-utils,
+  blueprint-compiler,
+  python3,
+  fetchurl,
 }:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
+let
+  # https://github.com/mufeedali/Wordbook/blob/1.0.0/scripts/generate-wn-db.py
+  wordnetData = fetchurl {
+    url = "https://github.com/globalwordnet/english-wordnet/releases/download/2025-edition/english-wordnet-2025-plus.xml.gz";
+    hash = "sha256-MfSvFsVLUy/VSE1MwzruWIoxu1twaDroGXhC/eW1hrw=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "wordbook";
-  version = "0.4.0";
-  pyproject = false; # Built with meson
+  version = "1.0.0";
 
   src = fetchFromGitHub {
-    owner = "fushinari";
+    owner = "mufeedali";
     repo = "Wordbook";
     tag = finalAttrs.version;
-    hash = "sha256-oiAXSDJJtlV6EIHzi+jFv+Ym1XHCMLx9DN1YRiXZNzc=";
+    hash = "sha256-sn0ssKz/Mf+GSH8+hXAuJ59wLSHIZGFSB/9HrZNrhuc=";
+  };
+
+  # This commit is from the upstream wn repo's main branch.
+  # To update: git ls-remote https://github.com/mufeedali/wn.git main.
+  wnSrc = fetchFromGitHub {
+    owner = "mufeedali";
+    repo = "wn";
+    rev = "9b51a749ff167a0b0ded55fc5b23448a0e21eb45";
+    hash = "sha256-Qh2hixZ/tilrLxVcms7hSLBnERRMUJa96ORODn8T9yo=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
@@ -33,33 +52,50 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     appstream-glib
     desktop-file-utils
     gobject-introspection
+    blueprint-compiler
+    python3
   ];
 
   buildInputs = [
     libadwaita
+    python3
+    python3.pkgs.pygobject3
+    python3.pkgs.backports-zstd
+    python3.pkgs.rapidfuzz
+    python3.pkgs.pydantic
   ];
 
-  dependencies = with python3.pkgs; [
-    pygobject3
-    wn
-  ];
+  # Copy the wn submodule to subprojects/wn
+  postPatch = ''
+    cp -rs ${finalAttrs.wnSrc}/* subprojects/wn/
+
+    substituteInPlace scripts/generate-wn-db.py \
+        --replace-fail 'https://github.com/globalwordnet/english-wordnet/releases/download/2025-edition/english-wordnet-2025-plus.xml.gz' 'file://${wordnetData}' \
+        --replace-fail 'https://en-word.net/static/english-wordnet-2025-plus.xml.gz' 'file://${wordnetData}'
 
-  # prevent double wrapping
-  dontWrapGApps = true;
+  '';
 
   preFixup = ''
-    makeWrapperArgs+=(
-      --prefix PATH ":" "${lib.makeBinPath [ espeak-ng ]}"
-      "''${gappsWrapperArgs[@]}"
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "${
+        python3.withPackages (
+          ps: with ps; [
+            pygobject3
+            backports-zstd
+            rapidfuzz
+            pydantic
+          ]
+        )
+      }/${python3.sitePackages}"
     )
   '';
 
   meta = {
     description = "Offline English-English dictionary application built for GNOME";
-    mainProgram = "wordbook";
-    homepage = "https://github.com/fushinari/Wordbook";
+    homepage = "https://github.com/mufeedali/Wordbook";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ zendo ];
+    mainProgram = "wordbook";
   };
 })
