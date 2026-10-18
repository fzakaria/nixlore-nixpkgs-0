From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix python makeWrapperArgs with __structuredAttrs
Date: Sun, 18 Oct 2026 23:54:31 +0000
Message-ID: <575801.patch.6b01148e2e97@nixpkgs.nixlore.dev>
In-Reply-To: <575801@nixpkgs.nixlore.dev>
References: <575801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575801/commits/6b01148e2e976730161c202085951545e40a7cf3
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonPackage and buildPythonApplication now default to
__structuredAttrs = true, so makeWrapperArgs reaches wrapPythonPrograms
as a real bash array. Elements are no longer word-split or
shell-expanded, which breaks three common patterns:

- several arguments packed into one string, such as
  "--prefix PATH : ${...}", which makeWrapper rejects with
  "makeWrapper doesn't understand the arg ..."
- "\${gappsWrapperArgs[@]}" or "\${qtWrapperArgs[@]}" as list
  elements, which also fail the build
- build-time shell variables ($out, $PYTHONPATH, $GI_TYPELIB_PATH, ...)
  and shell quoting inside elements. These build fine but end up as
  literal strings in the wrapper, e.g. beets got
  export GI_TYPELIB_PATH='$GI_TYPELIB_PATH', and gam's --run lines
  became single-quoted commands that abort the wrapper.

Split packed strings into one element per argument, append the
gapps/qt wrapper args in preFixup, use placeholder "out" instead of
$out, move other build-time variables into preFixup, and drop the
now-literal quotes.

Also fix the makeWrapperArgs example in the python propagated-inputs
warning.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../office/activitywatch/default.nix          |  5 ++-
 pkgs/by-name/af/afew/package.nix              |  5 ++-
 pkgs/by-name/am/amd-debug-tools/package.nix   | 15 ++++----
 pkgs/by-name/be/better-control/package.nix    | 10 ++++--
 pkgs/by-name/bu/buttermanager/package.nix     |  8 ++---
 pkgs/by-name/de/deface/package.nix            |  5 ++-
 pkgs/by-name/eb/ebpf-usb/package.nix          |  4 ++-
 pkgs/by-name/es/esphome/package.nix           |  2 +-
 pkgs/by-name/ga/gam/package.nix               | 10 +++---
 pkgs/by-name/ge/gearlever/package.nix         | 34 +++++++++++--------
 pkgs/by-name/ge/gerbolyze/package.nix         | 13 +++----
 .../kn/knot-resolver-manager_6/package.nix    | 12 +++----
 pkgs/by-name/mo/morphosis/package.nix         | 10 ++++--
 pkgs/by-name/mo/mov-cli/package.nix           |  5 ++-
 pkgs/by-name/ne/newelle/package.nix           | 20 ++++++-----
 pkgs/by-name/od/odoo17/package.nix            | 13 +++----
 pkgs/by-name/od/odoo19/package.nix            | 13 +++----
 pkgs/by-name/pa/pantalaimon/package.nix       |  6 ++--
 pkgs/by-name/pi/pince/package.nix             | 29 ++++++++++++----
 pkgs/by-name/re/rednotebook/package.nix       | 10 +++---
 pkgs/by-name/sa/sasview/package.nix           |  6 ++--
 pkgs/by-name/sb/sbomnix/package.nix           | 21 ++++++------
 pkgs/by-name/sl/sla2pdf/package.nix           |  5 ++-
 pkgs/by-name/ta/tarsnapper/package.nix        |  7 +++-
 pkgs/by-name/ta/tartube/package.nix           |  5 ++-
 pkgs/by-name/ta/tauon/package.nix             |  9 ++---
 pkgs/by-name/ti/tiddit/package.nix            |  7 ++--
 pkgs/by-name/ty/typ2docx/package.nix          |  8 ++---
 pkgs/by-name/ve/vectorcode/package.nix        |  9 ++---
 .../python/mk-python-derivation.nix           |  2 +-
 .../python-modules/beets/default.nix          | 13 +++----
 .../dnf-plugins-core/default.nix              |  2 +-
 .../python-modules/flet-cli/default.nix       |  9 ++---
 .../python-modules/flet/default.nix           |  9 ++---
 .../python-modules/maestral/default.nix       |  2 +-
 .../python-modules/mip/default.nix            |  8 +++--
 36 files changed, 202 insertions(+), 149 deletions(-)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index c89ece308897..acba08e1a580 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -115,7 +115,10 @@ rec {
     dontWrapQtApps = true;
 
     makeWrapperArgs = [
-      "--suffix PATH : ${lib.makeBinPath [ xdg-utils ]}"
+      "--suffix"
+      "PATH"
+      ":"
+      (lib.makeBinPath [ xdg-utils ])
     ];
 
     postInstall = ''
diff --git a/pkgs/by-name/af/afew/package.nix b/pkgs/by-name/af/afew/package.nix
index b05832844862..4a73e3afecd7 100644
--- a/pkgs/by-name/af/afew/package.nix
+++ b/pkgs/by-name/af/afew/package.nix
@@ -46,7 +46,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]);
 
   makeWrapperArgs = [
-    ''--prefix PATH ':' "${pkgs.notmuch}/bin"''
+    "--prefix"
+    "PATH"
+    ":"
+    "${pkgs.notmuch}/bin"
   ];
 
   outputs = [
diff --git a/pkgs/by-name/am/amd-debug-tools/package.nix b/pkgs/by-name/am/amd-debug-tools/package.nix
index 226caa0d22ba..e3fe2a73c964 100644
--- a/pkgs/by-name/am/amd-debug-tools/package.nix
+++ b/pkgs/by-name/am/amd-debug-tools/package.nix
@@ -40,13 +40,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        acpica-tools
-        ethtool
-        libdisplay-info
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      acpica-tools
+      ethtool
+      libdisplay-info
+    ])
   ];
 
   # Tests require hardware-specific features
diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
index 429ec584436a..551b9b260313 100644
--- a/pkgs/by-name/be/better-control/package.nix
+++ b/pkgs/by-name/be/better-control/package.nix
@@ -70,9 +70,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapGApps = true;
 
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   makeWrapperArgs = [
-    "\${gappsWrapperArgs[@]}"
-    "--prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath finalAttrs.runtimeDeps)
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/bu/buttermanager/package.nix b/pkgs/by-name/bu/buttermanager/package.nix
index fef9f87e23b7..fed9efbfe80e 100644
--- a/pkgs/by-name/bu/buttermanager/package.nix
+++ b/pkgs/by-name/bu/buttermanager/package.nix
@@ -32,10 +32,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapQtApps = true;
   dontWrapGApps = true;
-  makeWrapperArgs = [
-    "\${qtWrapperArgs[@]}"
-    "\${gappsWrapperArgs[@]}"
-  ];
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   postInstall = ''
     substituteInPlace packaging/buttermanager.desktop \
diff --git a/pkgs/by-name/de/deface/package.nix b/pkgs/by-name/de/deface/package.nix
index e58799e2448f..2f9d78937348 100644
--- a/pkgs/by-name/de/deface/package.nix
+++ b/pkgs/by-name/de/deface/package.nix
@@ -35,7 +35,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   # Native onnxruntime lib used by Python module onnxruntime can't find its other libs without this
   makeWrapperArgs = [
-    ''--prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pkgs.onnxruntime ]}"''
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ pkgs.onnxruntime ])
   ];
 
   pythonImportsCheck = [
diff --git a/pkgs/by-name/eb/ebpf-usb/package.nix b/pkgs/by-name/eb/ebpf-usb/package.nix
index 0530ea3e87a3..19861bfe5a12 100644
--- a/pkgs/by-name/eb/ebpf-usb/package.nix
+++ b/pkgs/by-name/eb/ebpf-usb/package.nix
@@ -18,7 +18,9 @@ python3Packages.buildPythonApplication {
   };
 
   makeWrapperArgs = [
-    "--set PYTHONUNBUFFERED 1"
+    "--set"
+    "PYTHONUNBUFFERED"
+    "1"
   ];
 
   pythonPath = [
diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index e25e132a1935..df59253a10b2 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -120,7 +120,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     "--prefix"
     "PYTHONPATH"
     ":"
-    "$out/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}"
+    "${placeholder "out"}/${python.sitePackages}:${python.pkgs.makePythonPath finalAttrs.passthru.dependencies}"
 
     "--prefix"
     "LD_LIBRARY_PATH"
diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index fc81ffeafaeb..f41d7c0b4c70 100644
--- a/pkgs/by-name/ga/gam/package.nix
+++ b/pkgs/by-name/ga/gam/package.nix
@@ -57,15 +57,15 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "GAM_CA_FILE"
     "${cacert}/etc/ssl/certs/ca-bundle.crt"
     "--run"
-    "'export GAMCFGDIR=\"\${XDG_CONFIG_HOME:-$HOME/.config}/gam\"'"
+    "export GAMCFGDIR=\"\${XDG_CONFIG_HOME:-$HOME/.config}/gam\""
     "--run"
-    "'export GAMUSERCONFIGDIR=\"\${XDG_CONFIG_HOME:-$HOME/.config}/gam\"'"
+    "export GAMUSERCONFIGDIR=\"\${XDG_CONFIG_HOME:-$HOME/.config}/gam\""
     "--run"
-    "'export GAMSITECONFIGDIR=\"\${XDG_CONFIG_HOME:-$HOME/.config}/gam\"'"
+    "export GAMSITECONFIGDIR=\"\${XDG_CONFIG_HOME:-$HOME/.config}/gam\""
     "--run"
-    "'export GAMCACHEDIR=\"\${XDG_CACHE_HOME:-$HOME/.cache}/gam\"'"
+    "export GAMCACHEDIR=\"\${XDG_CACHE_HOME:-$HOME/.cache}/gam\""
     "--run"
-    "'export GAMDRIVEDIR=\"$PWD\"'"
+    "export GAMDRIVEDIR=\"$PWD\""
   ];
 
   pythonImportsCheck = [ "gam" ];
diff --git a/pkgs/by-name/ge/gearlever/package.nix b/pkgs/by-name/ge/gearlever/package.nix
index 4363793b3d49..77e9260d5e9f 100644
--- a/pkgs/by-name/ge/gearlever/package.nix
+++ b/pkgs/by-name/ge/gearlever/package.nix
@@ -73,22 +73,26 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dontWrapGApps = true;
 
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   makeWrapperArgs = [
-    "\${gappsWrapperArgs[@]}"
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        file
-        _7zz # 7zz
-        which
-        appimage-run
-        desktop-file-utils # update-desktop-database
-        gtk4.dev # gtk4-launch
-        bintools # readelf
-        libnotify # notify-send
-        dwarfs # dwarfsextract, dwarfsck
-        squashfs-tools # unsquashfs
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      file
+      _7zz # 7zz
+      which
+      appimage-run
+      desktop-file-utils # update-desktop-database
+      gtk4.dev # gtk4-launch
+      bintools # readelf
+      libnotify # notify-send
+      dwarfs # dwarfsextract, dwarfsck
+      squashfs-tools # unsquashfs
+    ])
   ];
 
   meta = {
diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
index a5a13ccc60c1..966bc24e1fa7 100644
--- a/pkgs/by-name/ge/gerbolyze/package.nix
+++ b/pkgs/by-name/ge/gerbolyze/package.nix
@@ -71,12 +71,13 @@ python3Packages.buildPythonApplication {
   ];
 
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        resvg
-        svg-flatten
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      resvg
+      svg-flatten
+    ])
   ];
 
   preCheck = ''
diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index 651dc0b56bac..e2f6fe85c1da 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -51,14 +51,10 @@ python3Packages.buildPythonApplication {
       # used by policy.slice_randomize_psl()
       psl
     ];
-  makeWrapperArgs = [
-    "--set"
-    "LUA_PATH"
-    ''"$LUA_PATH"''
-    "--set"
-    "LUA_CPATH"
-    ''"$LUA_CPATH"''
-  ];
+  preFixup = ''
+    makeWrapperArgs+=(--set LUA_PATH "$LUA_PATH")
+    makeWrapperArgs+=(--set LUA_CPATH "$LUA_CPATH")
+  '';
   # basic test that the wrapping works
   postCheck = lib.optionalString extraFeatures ''
     makeWrapper '${kresd}/bin/kresd' ./kresd \
diff --git a/pkgs/by-name/mo/morphosis/package.nix b/pkgs/by-name/mo/morphosis/package.nix
index f4fd586bb0a0..5724e2323b56 100644
--- a/pkgs/by-name/mo/morphosis/package.nix
+++ b/pkgs/by-name/mo/morphosis/package.nix
@@ -52,9 +52,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dependencies = with python3Packages; [ pygobject3 ];
 
   dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   makeWrapperArgs = [
-    "\${gappsWrapperArgs[@]}"
-    "--prefix PATH : ${lib.makeBinPath [ pandoc ]}"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ pandoc ])
   ];
 
   passthru = {
diff --git a/pkgs/by-name/mo/mov-cli/package.nix b/pkgs/by-name/mo/mov-cli/package.nix
index 76ab75a12ab5..519276e35af5 100644
--- a/pkgs/by-name/mo/mov-cli/package.nix
+++ b/pkgs/by-name/mo/mov-cli/package.nix
@@ -55,7 +55,10 @@ python3.pkgs.buildPythonPackage (finalAttrs: {
       ];
     in
     [
-      "--prefix PATH : ${binPath}"
+      "--prefix"
+      "PATH"
+      ":"
+      binPath
     ];
 
   meta = {
diff --git a/pkgs/by-name/ne/newelle/package.nix b/pkgs/by-name/ne/newelle/package.nix
index 15fc6d232eed..3a744baaace1 100644
--- a/pkgs/by-name/ne/newelle/package.nix
+++ b/pkgs/by-name/ne/newelle/package.nix
@@ -87,15 +87,19 @@ python3Packages.buildPythonApplication {
 
   dontWrapGApps = true;
 
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   makeWrapperArgs = [
-    "\${gappsWrapperArgs[@]}"
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        lsb-release
-        bash
-        ffmpeg
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      lsb-release
+      bash
+      ffmpeg
+    ])
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/od/odoo17/package.nix b/pkgs/by-name/od/odoo17/package.nix
index 35cfcf46d281..eaa2003e040c 100644
--- a/pkgs/by-name/od/odoo17/package.nix
+++ b/pkgs/by-name/od/odoo17/package.nix
@@ -47,12 +47,13 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        wkhtmltopdf
-        rtlcss
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      wkhtmltopdf
+      rtlcss
+    ])
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/od/odoo19/package.nix b/pkgs/by-name/od/odoo19/package.nix
index 424d722b41dd..99b8515bb464 100644
--- a/pkgs/by-name/od/odoo19/package.nix
+++ b/pkgs/by-name/od/odoo19/package.nix
@@ -34,12 +34,13 @@ python.pkgs.buildPythonApplication rec {
   '';
 
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        wkhtmltopdf
-        rtlcss
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      wkhtmltopdf
+      rtlcss
+    ])
   ];
 
   build-system = with python.pkgs; [
diff --git a/pkgs/by-name/pa/pantalaimon/package.nix b/pkgs/by-name/pa/pantalaimon/package.nix
index 8f34959791d7..2b6e6bd1807f 100644
--- a/pkgs/by-name/pa/pantalaimon/package.nix
+++ b/pkgs/by-name/pa/pantalaimon/package.nix
@@ -72,9 +72,9 @@ python3Packages.buildPythonApplication rec {
   ];
 
   dontWrapGApps = enableDbusUi;
-  makeWrapperArgs = lib.optionals enableDbusUi [
-    "\${gappsWrapperArgs[@]}"
-  ];
+  preFixup = lib.optionalString enableDbusUi ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
 
   # darwin has difficulty communicating with server, fails some integration tests
   # Tests are incompatible with pytest>=8 and Python 3.13
diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
index 9a757ae3c59d..4f49dc2d2d0c 100644
--- a/pkgs/by-name/pi/pince/package.nix
+++ b/pkgs/by-name/pi/pince/package.nix
@@ -142,13 +142,28 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   makeWrapperArgs = [
-    ''--chdir "$out/lib/pince"''
-    ''--prefix LD_LIBRARY_PATH : "${LDPath}"''
-    ''--prefix GI_TYPELIB_PATH : "${GIPath}"''
-    ''--set PYTHONPATH "$out/lib/pince"''
-    ''--set PYTHONDONTWRITEBYTECODE "1"''
-    ''--add-flags "$out/lib/pince/PINCE.py"''
-    ''--prefix PATH : "${lib.makeBinPath [ pythonEnv ]}"''
+    "--chdir"
+    "${placeholder "out"}/lib/pince"
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    LDPath
+    "--prefix"
+    "GI_TYPELIB_PATH"
+    ":"
+    GIPath
+    "--set"
+    "PYTHONPATH"
+    "${placeholder "out"}/lib/pince"
+    "--set"
+    "PYTHONDONTWRITEBYTECODE"
+    "1"
+    "--add-flags"
+    "${placeholder "out"}/lib/pince/PINCE.py"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ pythonEnv ])
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/re/rednotebook/package.nix b/pkgs/by-name/re/rednotebook/package.nix
index ec9d57981a9d..fab4af49651a 100644
--- a/pkgs/by-name/re/rednotebook/package.nix
+++ b/pkgs/by-name/re/rednotebook/package.nix
@@ -43,11 +43,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyyaml
   ]);
 
-  makeWrapperArgs = [
-    "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
-    "--prefix XDG_DATA_DIRS : $out/share"
-    "--suffix XDG_DATA_DIRS : $XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH"
-  ];
+  preFixup = ''
+    makeWrapperArgs+=(--set GI_TYPELIB_PATH "$GI_TYPELIB_PATH")
+    makeWrapperArgs+=(--prefix XDG_DATA_DIRS : "$out/share")
+    makeWrapperArgs+=(--suffix XDG_DATA_DIRS : "$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH")
+  '';
 
   pythonImportsCheck = [ "rednotebook" ];
 
diff --git a/pkgs/by-name/sa/sasview/package.nix b/pkgs/by-name/sa/sasview/package.nix
index 3ec5bc79ea59..bd144638a68c 100644
--- a/pkgs/by-name/sa/sasview/package.nix
+++ b/pkgs/by-name/sa/sasview/package.nix
@@ -97,9 +97,9 @@ python3.pkgs.buildPythonApplication {
 
   dontWrapQtApps = true;
 
-  makeWrapperArgs = [
-    "\${qtWrapperArgs[@]}"
-  ];
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
 
   nativeCheckInputs =
     with python3.pkgs;
diff --git a/pkgs/by-name/sb/sbomnix/package.nix b/pkgs/by-name/sb/sbomnix/package.nix
index 8180b33f1a51..f52325d36aa4 100644
--- a/pkgs/by-name/sb/sbomnix/package.nix
+++ b/pkgs/by-name/sb/sbomnix/package.nix
@@ -27,16 +27,17 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   };
 
   makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        git
-        nix
-        python3.pkgs.graphviz
-        nix-visualize
-        vulnix
-        grype
-      ]
-    }"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      git
+      nix
+      python3.pkgs.graphviz
+      nix-visualize
+      vulnix
+      grype
+    ])
   ];
 
   build-system = [ python3.pkgs.setuptools ];
diff --git a/pkgs/by-name/sl/sla2pdf/package.nix b/pkgs/by-name/sl/sla2pdf/package.nix
index 92138f3c998e..bb7e6cb517da 100644
--- a/pkgs/by-name/sl/sla2pdf/package.nix
+++ b/pkgs/by-name/sl/sla2pdf/package.nix
@@ -20,7 +20,10 @@ python3.pkgs.buildPythonApplication {
   build-system = [ python3.pkgs.setuptools ];
 
   makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ scribus ]}"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ scribus ])
   ];
 
   meta = {
diff --git a/pkgs/by-name/ta/tarsnapper/package.nix b/pkgs/by-name/ta/tarsnapper/package.nix
index e1f819f74a9c..ef492cb48af5 100644
--- a/pkgs/by-name/ta/tarsnapper/package.nix
+++ b/pkgs/by-name/ta/tarsnapper/package.nix
@@ -48,7 +48,12 @@ python3Packages.buildPythonApplication rec {
   # Remove standard module argparse from requirements
   pythonRemoveDeps = [ "argparse" ];
 
-  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ tarsnap ]}" ];
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ tarsnap ])
+  ];
 
   pythonImportsCheck = [ "tarsnapper" ];
 
diff --git a/pkgs/by-name/ta/tartube/package.nix b/pkgs/by-name/ta/tartube/package.nix
index e7b9f6b9908f..1a46c00ca02a 100644
--- a/pkgs/by-name/ta/tartube/package.nix
+++ b/pkgs/by-name/ta/tartube/package.nix
@@ -67,7 +67,10 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
 
   makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ youtube-dl ]}"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ youtube-dl ])
   ];
 
   meta = {
diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index 0ac99dd22249..380dc53fa6ad 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -160,12 +160,13 @@ python3Packages.buildPythonApplication {
     "--prefix"
     "PYTHONPATH"
     ":"
-    "$out/share/tauon"
-    "--set"
-    "GI_TYPELIB_PATH"
-    "$GI_TYPELIB_PATH"
+    "${placeholder "out"}/share/tauon"
   ];
 
+  preFixup = ''
+    makeWrapperArgs+=(--set GI_TYPELIB_PATH "$GI_TYPELIB_PATH")
+  '';
+
   postInstall = ''
     mv $out/bin/tauonmb $out/bin/tauon
     mkdir -p $out/share/applications
diff --git a/pkgs/by-name/ti/tiddit/package.nix b/pkgs/by-name/ti/tiddit/package.nix
index 0d130d9384c7..4ea18e935141 100644
--- a/pkgs/by-name/ti/tiddit/package.nix
+++ b/pkgs/by-name/ti/tiddit/package.nix
@@ -39,11 +39,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
       fermi2
       ropebwt2
     ])
-    "--set"
-    "PYTHONPATH"
-    "$PYTHONPATH"
   ];
 
+  preFixup = ''
+    makeWrapperArgs+=(--set PYTHONPATH "$PYTHONPATH")
+  '';
+
   meta = {
     homepage = "https://github.com/SciLifeLab/TIDDIT";
     description = "Identify chromosomal rearrangements using Mate Pair or Paired End sequencing data";
diff --git a/pkgs/by-name/ty/typ2docx/package.nix b/pkgs/by-name/ty/typ2docx/package.nix
index 6ce59f42b672..52db73ed4c2e 100644
--- a/pkgs/by-name/ty/typ2docx/package.nix
+++ b/pkgs/by-name/ty/typ2docx/package.nix
@@ -69,12 +69,12 @@ python3Packages.buildPythonApplication rec {
     "PATH"
     ":"
     "${lib.makeBinPath [ pandoc ]}"
-    "--prefix"
-    "PYTHONPATH"
-    ":"
-    "$PYTHONPATH"
   ];
 
+  preFixup = ''
+    makeWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = {
diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index fe3da8ac47be..b243d5f91518 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -168,12 +168,9 @@ python.pkgs.buildPythonApplication rec {
     installShellCompletion vectorcode.{bash,zsh}
   '';
 
-  makeWrapperArgs = [
-    "--prefix"
-    "PYTHONPATH"
-    ":"
-    "$PYTHONPATH"
-  ];
+  preFixup = ''
+    makeWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
+  '';
 
   pythonImportsCheck = [ "vectorcode" ];
 
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index c38259c642f1..8c52770d3641 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -272,7 +272,7 @@ lib.extendMkDerivation {
                 * If ${theirName} provides executables that are called at run time, pass its
                   bin path to makeWrapperArgs:
 
-                      makeWrapperArgs = [ "--prefix PATH : ''${lib.makeBinPath [ ${getName drv} ] }" ];
+                      makeWrapperArgs = [ "--prefix" "PATH" ":" (lib.makeBinPath [ ${getName drv} ]) ];
 
               ${optionalLocation}
             '';
diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 1fd7d852811d..90f39311dae3 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -173,15 +173,12 @@ buildPythonPackage (finalAttrs: {
     cp extra/_beet $out/share/zsh/site-functions/
   '';
 
-  makeWrapperArgs = [
-    "--set"
-    "GI_TYPELIB_PATH"
-    "$GI_TYPELIB_PATH"
-
-    "--set"
-    "GST_PLUGIN_SYSTEM_PATH_1_0"
-    "$GST_PLUGIN_SYSTEM_PATH_1_0"
+  preFixup = ''
+    makeWrapperArgs+=(--set GI_TYPELIB_PATH "$GI_TYPELIB_PATH")
+    makeWrapperArgs+=(--set GST_PLUGIN_SYSTEM_PATH_1_0 "$GST_PLUGIN_SYSTEM_PATH_1_0")
+  '';
 
+  makeWrapperArgs = [
     "--prefix"
     "PATH"
     ":"
diff --git a/pkgs/development/python-modules/dnf-plugins-core/default.nix b/pkgs/development/python-modules/dnf-plugins-core/default.nix
index 498d78c163c7..5a8e2b418a40 100644
--- a/pkgs/development/python-modules/dnf-plugins-core/default.nix
+++ b/pkgs/development/python-modules/dnf-plugins-core/default.nix
@@ -119,7 +119,7 @@ buildPythonPackage rec {
 
   makeWrapperArgs = [
     "--add-flags"
-    "--setopt=pluginpath=$out/${python.sitePackages}/dnf-plugins"
+    "--setopt=pluginpath=${placeholder "out"}/${python.sitePackages}/dnf-plugins"
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/flet-cli/default.nix b/pkgs/development/python-modules/flet-cli/default.nix
index e3665998a44a..22112aeef69b 100644
--- a/pkgs/development/python-modules/flet-cli/default.nix
+++ b/pkgs/development/python-modules/flet-cli/default.nix
@@ -37,12 +37,9 @@ buildPythonPackage rec {
     "watchdog"
   ];
 
-  makeWrapperArgs = [
-    "--prefix"
-    "PYTHONPATH"
-    ":"
-    "$PYTHONPATH"
-  ];
+  preFixup = ''
+    makeWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
+  '';
 
   postInstall = ''
     mkdir -p $out/bin
diff --git a/pkgs/development/python-modules/flet/default.nix b/pkgs/development/python-modules/flet/default.nix
index cdf5e2e20934..da4e6fdfa778 100644
--- a/pkgs/development/python-modules/flet/default.nix
+++ b/pkgs/development/python-modules/flet/default.nix
@@ -37,12 +37,9 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  makeWrapperArgs = [
-    "--prefix"
-    "PYTHONPATH"
-    ":"
-    "$PYTHONPATH"
-  ];
+  preFixup = ''
+    makeWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
+  '';
 
   _flet_version = ''
     flet_version = "${version}"
diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
index 7872d821bc2c..237c1e2746b0 100644
--- a/pkgs/development/python-modules/maestral/default.nix
+++ b/pkgs/development/python-modules/maestral/default.nix
@@ -80,7 +80,7 @@ buildPythonPackage (finalAttrs: {
     "--prefix"
     "PYTHONPATH"
     ":"
-    "$out/${python.sitePackages}"
+    "${placeholder "out"}/${python.sitePackages}"
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
index e4b95dad54ec..740bcb34f29d 100644
--- a/pkgs/development/python-modules/mip/default.nix
+++ b/pkgs/development/python-modules/mip/default.nix
@@ -70,9 +70,11 @@ buildPythonPackage rec {
   '';
 
   # Make MIP use the Gurobi solver, if configured to do so
-  makeWrapperArgs = lib.optional gurobiSupport "--set GUROBI_HOME ${
-    if gurobiHome == null then gurobi.outPath else gurobiHome
-  }";
+  makeWrapperArgs = lib.optionals gurobiSupport [
+    "--set"
+    "GUROBI_HOME"
+    (if gurobiHome == null then gurobi.outPath else gurobiHome)
+  ];
 
   # Tests that rely on Gurobi are activated only when Gurobi support is enabled
   disabledTests = lib.optional (!gurobiSupport) "gurobi";
