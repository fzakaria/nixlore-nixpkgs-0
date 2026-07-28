From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] frama-c: 32.1 -> 33.0
Date: Tue, 28 Jul 2026 16:35:53 +0000
Message-ID: <546747.patch.55b567dafd9d@nixpkgs.nixlore.dev>
In-Reply-To: <546747@nixpkgs.nixlore.dev>
References: <546747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546747/commits/55b567dafd9dea48142efbbcc58e3913ab206ab3
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frama-c/package.nix | 27 ++++++++++-----------------
 pkgs/top-level/aliases.nix          |  2 +-
 2 files changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/fr/frama-c/package.nix b/pkgs/by-name/fr/frama-c/package.nix
index fea4bd606332..cc86c5a66bac 100644
--- a/pkgs/by-name/fr/frama-c/package.nix
+++ b/pkgs/by-name/fr/frama-c/package.nix
@@ -2,16 +2,14 @@
   lib,
   stdenv,
   darwin,
-  fetchurl,
+  fetchzip,
+  makeBinaryWrapper,
   graphviz,
   doxygen,
   ocamlPackages,
   coq,
   dune,
   why3,
-  gdk-pixbuf,
-  wrapGAppsHook3,
-  withGui ? true,
   withWP ? true,
   withMarkdown ? true,
   withApron ? true,
@@ -20,14 +18,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frama-c";
-  version = "32.1";
-  slang = "Germanium";
+  version = "33.0";
+  slang = "Arsenic";
 
   __structuredAttrs = true;
 
-  src = fetchurl {
+  src = fetchzip {
     url = "https://frama-c.com/download/frama-c-${finalAttrs.version}-${finalAttrs.slang}.tar.gz";
-    hash = "sha256-3V1uid9d3mpAs4vq0wLQpbmGCxw7ZbzYU2CneAh8E+I=";
+    hash = "sha256-QGqEwwyNFEVrUoE179Yz2AR2s5wWbkUrP3EsnQw9Cjo=";
   };
 
   preConfigure = ''
@@ -38,8 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   nativeBuildInputs = [
-    wrapGAppsHook3
     dune
+    makeBinaryWrapper
   ]
   ++ (with ocamlPackages; [
     ocaml
@@ -65,10 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
       yojson
       zarith
     ]
-    ++ lib.optionals withGui [
-      lablgtk3
-      lablgtk3-sourceview3
-    ]
     ++ lib.optionals withWP [
       why3
     ]
@@ -113,7 +107,8 @@ stdenv.mkDerivation (finalAttrs: {
       ocamlPath = lib.makeSearchPath "/lib/ocaml/${ocamlPackages.ocaml.version}/site-lib" runtimeDeps;
     in
     ''
-      gappsWrapperArgs+=(--prefix OCAMLPATH ':' ${ocamlPath}:$out/lib/)
+      wrapProgram $out/bin/frama-c \
+        --prefix OCAMLPATH : ${ocamlPath}:$out/lib/
     '';
 
   meta = {
@@ -133,8 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     mainProgram = "frama-c";
-    broken =
-      !lib.versionAtLeast ocamlPackages.ocaml.version "4.14"
-      || lib.versionAtLeast ocamlPackages.ocaml.version "5.5";
+    broken = !lib.versionAtLeast ocamlPackages.ocaml.version "4.14";
   };
 })
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0907c097a256..5c5828c4a73f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -871,7 +871,7 @@ mapAliases {
   forgejo-actions-runner = throw "'forgejo-actions-runner' has been renamed to/replaced by 'forgejo-runner'"; # Converted to throw 2025-10-27
   fped = throw "'fped' has been removed, as it is unmaintained upstream and depends on GTK 2. Consider using 'kicad' instead."; # Added 2026-05-22
   fractal-next = throw "'fractal-next' has been renamed to/replaced by 'fractal'"; # Converted to throw 2025-10-27
-  framac = frama-c; # Added 2026-04-24
+  framac = warnAlias "'framac' has been renamed to 'frama-c'" frama-c; # Added 2026-04-24
   framework-system-tools = throw "'framework-system-tools' has been renamed to/replaced by 'framework-tool'"; # Converted to throw 2025-10-27
   francis = throw "'francis' has been renamed to/replaced by 'kdePackages.francis'"; # Converted to throw 2025-10-27
   freebsdCross = throw "'freebsdCross' has been renamed to/replaced by 'freebsd'"; # Converted to throw 2025-10-27
