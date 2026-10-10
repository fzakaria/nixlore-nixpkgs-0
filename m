From: "oliverpool" <git@olivier.pfad.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] hareThirdParty.hare-gi: use proposed upstream patch
Date: Sat, 10 Oct 2026 16:02:57 +0000
Message-ID: <572532.patch.f06493b77afb@nixpkgs.nixlore.dev>
In-Reply-To: <572532@nixpkgs.nixlore.dev>
References: <572532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572532/commits/f06493b77afbca250e52accf8cdbe33c2738365a
X-GitHub-Login: oliverpool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hiprompt-gtk/package.nix      |  3 ++-
 .../hare-third-party/hare-adwaita/default.nix |  7 +------
 .../hare-third-party/hare-gi/default.nix      | 20 ++++++++-----------
 .../hare-gtk4-layer-shell/default.nix         |  7 +------
 4 files changed, 12 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/hi/hiprompt-gtk/package.nix b/pkgs/by-name/hi/hiprompt-gtk/package.nix
index 2fde8a681d27..22fdb32a99d3 100644
--- a/pkgs/by-name/hi/hiprompt-gtk/package.nix
+++ b/pkgs/by-name/hi/hiprompt-gtk/package.nix
@@ -26,12 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     hareHook
     pkg-config
     himitsu
+    # generated .ha files
     hareThirdParty.hare-gi
     hareThirdParty.hare-adwaita
     hareThirdParty.hare-gtk4-layer-shell
   ];
   buildInputs = [
-    # needed to get the propagatedBuildInputs
+    # propagated .h headers
     hareThirdParty.hare-gi
     hareThirdParty.hare-adwaita
     hareThirdParty.hare-gtk4-layer-shell
diff --git a/pkgs/development/hare-third-party/hare-adwaita/default.nix b/pkgs/development/hare-third-party/hare-adwaita/default.nix
index de7fe2314205..e40a2098785e 100644
--- a/pkgs/development/hare-third-party/hare-adwaita/default.nix
+++ b/pkgs/development/hare-third-party/hare-adwaita/default.nix
@@ -1,5 +1,4 @@
 {
-  buildEnv,
   fetchFromSourcehut,
   hareHook,
   hareThirdParty,
@@ -30,10 +29,6 @@ let
     libadwaita.dev
     pango.dev
   ];
-  usrShare = buildEnv {
-    name = "usr-share";
-    paths = scriptDeps;
-  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-adwaita";
@@ -58,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace scripts/generate \
-      --replace-fail "/usr/share/gir-1.0/" "${usrShare}/share/gir-1.0/"
+      --replace-fail "/usr/share/gir-1.0/" "gir-1.0/"
   '';
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
diff --git a/pkgs/development/hare-third-party/hare-gi/default.nix b/pkgs/development/hare-third-party/hare-gi/default.nix
index 66fec6ca53e5..e6ce66d2d338 100644
--- a/pkgs/development/hare-third-party/hare-gi/default.nix
+++ b/pkgs/development/hare-third-party/hare-gi/default.nix
@@ -1,6 +1,6 @@
 {
-  buildEnv,
   fetchFromSourcehut,
+  fetchpatch,
   hareHook,
   lib,
   stdenv,
@@ -32,10 +32,6 @@ let
     gtk4.dev
     graphene.dev
   ];
-  usrShare = buildEnv {
-    name = "usr-share";
-    paths = scriptDeps;
-  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-gi";
@@ -48,19 +44,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-L9BatUF+5SJhkFpzvjkDGMk2bSlQCv4ed2W5gJz6P+4=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://lists.sr.ht/~yerinalexey/public-inbox/patches/72004/mbox";
+      hash = "sha256-Ws+Z349H1aGo/AOQFWXXHl5Sj46bBXjTzXK8Z7VVz0s=";
+    })
+  ];
+
   strictDeps = true;
   __structuredAttrs = true;
 
   nativeBuildInputs = [ hareHook ] ++ scriptDeps;
   propagatedBuildInputs = scriptDeps;
 
-  postPatch = ''
-    substituteInPlace scripts/generate-gtk3 \
-      --replace-fail "/usr/share/gir-1.0/" "${usrShare}/share/gir-1.0/"
-    substituteInPlace scripts/generate-gtk4 \
-      --replace-fail "/usr/share/gir-1.0/" "${usrShare}/share/gir-1.0/"
-  '';
-
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
   doCheck = true;
diff --git a/pkgs/development/hare-third-party/hare-gtk4-layer-shell/default.nix b/pkgs/development/hare-third-party/hare-gtk4-layer-shell/default.nix
index 7beb9b5eab32..e817cbf9d541 100644
--- a/pkgs/development/hare-third-party/hare-gtk4-layer-shell/default.nix
+++ b/pkgs/development/hare-third-party/hare-gtk4-layer-shell/default.nix
@@ -1,5 +1,4 @@
 {
-  buildEnv,
   fetchFromSourcehut,
   hareHook,
   hareThirdParty,
@@ -31,10 +30,6 @@ let
     harfbuzz.dev
     pango.dev
   ];
-  usrShare = buildEnv {
-    name = "usr-share";
-    paths = scriptDeps;
-  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare-gtk4-layer-shell";
@@ -59,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace scripts/generate \
-      --replace-fail "/usr/share/gir-1.0/" "${usrShare}/share/gir-1.0/"
+      --replace-fail "/usr/share/gir-1.0/" "gir-1.0/"
   '';
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
