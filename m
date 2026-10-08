From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] various: fix makeWrapperArgs
Date: Thu, 08 Oct 2026 18:09:25 +0000
Message-ID: <571813.patch.894dcf755e50@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/894dcf755e50788acaff50d73b65baab7344e881
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bleachbit/package.nix          | 6 +++---
 pkgs/by-name/ca/calligraphy/package.nix        | 4 +++-
 pkgs/by-name/cp/cpupower-gui/package.nix       | 4 +++-
 pkgs/by-name/hi/high-tide/package.nix          | 4 +++-
 pkgs/by-name/kr/krop/package.nix               | 4 +++-
 pkgs/by-name/me/meteo-qt/package.nix           | 4 +++-
 pkgs/by-name/pu/pulseaudio-dlna/package.nix    | 7 ++++++-
 pkgs/by-name/pu/pulsemeeter/package.nix        | 6 +++---
 pkgs/by-name/re/refine/package.nix             | 4 +++-
 pkgs/by-name/re/rewaita/package.nix            | 4 +++-
 pkgs/by-name/se/serigy/package.nix             | 4 +++-
 pkgs/by-name/sh/showtime/package.nix           | 4 +++-
 pkgs/by-name/sp/speedtest/package.nix          | 4 +++-
 pkgs/by-name/sp/spotiflac/package.nix          | 4 +++-
 pkgs/by-name/sw/switcheroo-control/package.nix | 4 +++-
 pkgs/by-name/te/teleprompter/package.nix       | 4 +++-
 pkgs/by-name/up/upscaler/package.nix           | 4 +++-
 pkgs/by-name/wp/wpgtk/package.nix              | 4 +++-
 18 files changed, 57 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/bl/bleachbit/package.nix b/pkgs/by-name/bl/bleachbit/package.nix
index c860e1c3f677..37d35711c38e 100644
--- a/pkgs/by-name/bl/bleachbit/package.nix
+++ b/pkgs/by-name/bl/bleachbit/package.nix
@@ -54,9 +54,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   # Prevent double wrapping from wrapGApps and wrapPythonProgram
   dontWrapGApps = true;
-  makeWrapperArgs = [
-    "\${gappsWrapperArgs[@]}"
-  ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   strictDeps = false;
 
diff --git a/pkgs/by-name/ca/calligraphy/package.nix b/pkgs/by-name/ca/calligraphy/package.nix
index 0bd587be04b8..3429759f7ba6 100644
--- a/pkgs/by-name/ca/calligraphy/package.nix
+++ b/pkgs/by-name/ca/calligraphy/package.nix
@@ -45,7 +45,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/cp/cpupower-gui/package.nix b/pkgs/by-name/cp/cpupower-gui/package.nix
index b823fdb21359..ce7b36b23954 100644
--- a/pkgs/by-name/cp/cpupower-gui/package.nix
+++ b/pkgs/by-name/cp/cpupower-gui/package.nix
@@ -86,7 +86,9 @@ python3Packages.buildPythonApplication rec {
   strictDeps = false;
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   postFixup = ''
     wrapPythonProgramsIn $out/lib "$out $propagatedBuildInputs"
diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index 91ceebb4eefb..6bdb9521e84e 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -66,7 +66,9 @@ python313Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/kr/krop/package.nix b/pkgs/by-name/kr/krop/package.nix
index bcbe1110564e..85de7158152d 100644
--- a/pkgs/by-name/kr/krop/package.nix
+++ b/pkgs/by-name/kr/krop/package.nix
@@ -32,7 +32,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ghostscript
   ];
 
-  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
 
   # Disable checks because of interference with older Qt versions // xcb
   doCheck = false;
diff --git a/pkgs/by-name/me/meteo-qt/package.nix b/pkgs/by-name/me/meteo-qt/package.nix
index ceb2d3254eea..60f87814aff2 100644
--- a/pkgs/by-name/me/meteo-qt/package.nix
+++ b/pkgs/by-name/me/meteo-qt/package.nix
@@ -44,7 +44,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "meteo_qt" ];
 
-  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
 
   meta = {
     description = "System tray application for weather status information";
diff --git a/pkgs/by-name/pu/pulseaudio-dlna/package.nix b/pkgs/by-name/pu/pulseaudio-dlna/package.nix
index f8fc1118d21b..5ad2bb2fdc1d 100644
--- a/pkgs/by-name/pu/pulseaudio-dlna/package.nix
+++ b/pkgs/by-name/pu/pulseaudio-dlna/package.nix
@@ -62,7 +62,12 @@ python3Packages.buildPythonApplication {
   # pulseaudio-dlna shells out to pactl to configure sinks and sources.
   # As pactl might not be in $PATH, add --suffix it (so pactl configured by the
   # user get priority)
-  makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ pulseaudio ]}" ];
+  makeWrapperArgs = [
+    "--suffix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ pulseaudio ])
+  ];
 
   # upstream has no tests
   checkPhase = ''
diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
index b80e37f80193..0bc99bc32cb6 100644
--- a/pkgs/by-name/pu/pulsemeeter/package.nix
+++ b/pkgs/by-name/pu/pulsemeeter/package.nix
@@ -46,9 +46,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gtk4
   ];
 
-  makeWrapperArgs = [
-    "\${gappsWrapperArgs[@]}"
-  ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   dontWrapGApps = true;
 
diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
index e7c6631778e8..387a66960436 100644
--- a/pkgs/by-name/re/refine/package.nix
+++ b/pkgs/by-name/re/refine/package.nix
@@ -62,7 +62,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   # NOTE: `postCheck` is intentionally not used here, as the entire checkPhase
   # is skipped by `buildPythonApplication`
diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index 4250900ab086..b02ff2a80667 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -63,7 +63,9 @@ python3Packages.buildPythonApplication {
   ];
 
   dontWrapGApps = true;
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/se/serigy/package.nix b/pkgs/by-name/se/serigy/package.nix
index ccec88ac5219..2a6f45a0da61 100644
--- a/pkgs/by-name/se/serigy/package.nix
+++ b/pkgs/by-name/se/serigy/package.nix
@@ -43,7 +43,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/sh/showtime/package.nix b/pkgs/by-name/sh/showtime/package.nix
index e55d73db9027..7854618c8437 100644
--- a/pkgs/by-name/sh/showtime/package.nix
+++ b/pkgs/by-name/sh/showtime/package.nix
@@ -58,7 +58,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [ pygobject3 ];
 
   dontWrapGApps = true;
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   pythonImportsCheck = [ "showtime" ];
 
diff --git a/pkgs/by-name/sp/speedtest/package.nix b/pkgs/by-name/sp/speedtest/package.nix
index 0e54f0552194..611a109eff22 100644
--- a/pkgs/by-name/sp/speedtest/package.nix
+++ b/pkgs/by-name/sp/speedtest/package.nix
@@ -54,7 +54,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapGAppsHook = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   meta = {
     description = "Graphical librespeed client written using GTK4 + libadwaita";
diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
index 9c91d27bc9c6..132f4c7e7a18 100644
--- a/pkgs/by-name/sp/spotiflac/package.nix
+++ b/pkgs/by-name/sp/spotiflac/package.nix
@@ -45,7 +45,9 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   env = {
     pnpmDeps = fetchPnpmDeps {
diff --git a/pkgs/by-name/sw/switcheroo-control/package.nix b/pkgs/by-name/sw/switcheroo-control/package.nix
index 8570d82e8f1d..136728e3feb8 100644
--- a/pkgs/by-name/sw/switcheroo-control/package.nix
+++ b/pkgs/by-name/sw/switcheroo-control/package.nix
@@ -58,7 +58,9 @@ python3Packages.buildPythonApplication {
 
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   meta = {
     description = "D-Bus service to check the availability of dual-GPU";
diff --git a/pkgs/by-name/te/teleprompter/package.nix b/pkgs/by-name/te/teleprompter/package.nix
index 50b602c81591..523a7df9dead 100644
--- a/pkgs/by-name/te/teleprompter/package.nix
+++ b/pkgs/by-name/te/teleprompter/package.nix
@@ -47,7 +47,9 @@ python3Packages.buildPythonApplication {
 
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/up/upscaler/package.nix b/pkgs/by-name/up/upscaler/package.nix
index 246e2369459e..a7f7d63475ff 100644
--- a/pkgs/by-name/up/upscaler/package.nix
+++ b/pkgs/by-name/up/upscaler/package.nix
@@ -73,7 +73,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   meta = {
     description = "Upscale and enhance images";
diff --git a/pkgs/by-name/wp/wpgtk/package.nix b/pkgs/by-name/wp/wpgtk/package.nix
index 28370985c435..e6d023a8851e 100644
--- a/pkgs/by-name/wp/wpgtk/package.nix
+++ b/pkgs/by-name/wp/wpgtk/package.nix
@@ -47,7 +47,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   # No test exist
   doCheck = false;
