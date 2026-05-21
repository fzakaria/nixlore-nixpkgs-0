From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordbook: 0.4.0 -> 1.0.0
Date: Thu, 21 May 2026 10:49:18 +0000
Message-ID: <522617.patch.fe4087d32e98@nixpkgs.nixlore.dev>
In-Reply-To: <522617@nixpkgs.nixlore.dev>
References: <522617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522617/commits/fe4087d32e98aec2f2613cb1d3c5687f69f5139e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wordbook/package.nix | 62 ++++++++++++++++++++--------
 1 file changed, 44 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/wo/wordbook/package.nix b/pkgs/by-name/wo/wordbook/package.nix
index 06ab4d66f9b0..05eac12328eb 100644
--- a/pkgs/by-name/wo/wordbook/package.nix
+++ b/pkgs/by-name/wo/wordbook/package.nix
@@ -1,30 +1,40 @@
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
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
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
   };
 
+  wnSrc = fetchFromGitHub {
+    owner = "mufeedali";
+    repo = "wn";
+    rev = "9b51a749ff167a0b0ded55fc5b23448a0e21eb45";
+    hash = "sha256-Qh2hixZ/tilrLxVcms7hSLBnERRMUJa96ORODn8T9yo=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
@@ -33,33 +43,49 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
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
+  '';
 
-  # prevent double wrapping
-  dontWrapGApps = true;
+  mesonFlags = [
+    "-Dinstall_wn_db=false"
+  ];
 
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
