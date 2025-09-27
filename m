From: "thattemperature" <2719023332@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.emacs-application-framework: remove unused dependency
Date: Sat, 27 Sep 2025 02:22:09 +0000
Message-ID: <446511.patch.4cec5dc12baa@nixpkgs.nixlore.dev>
In-Reply-To: <446511@nixpkgs.nixlore.dev>
References: <446511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446511/commits/4cec5dc12baa0f75fdf4bf4aff95f9acb12f5302
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages.nix  |   4 -
 .../emacs-application-framework/default.nix   | 137 ------------------
 .../emacs-application-framework/package.nix   | 135 +++++++++++++++++
 3 files changed, 135 insertions(+), 141 deletions(-)
 delete mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index 780f7903765b..4f2e408fe84a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -25,10 +25,6 @@ lib.packagesFromDirectoryRecursive {
 
   elpaca = callPackage ./manual-packages/elpaca { inherit (pkgs) git; };
 
-  emacs-application-framework = callPackage ./manual-packages/emacs-application-framework {
-    inherit (pkgs) git;
-  };
-
   lsp-bridge = callPackage ./manual-packages/lsp-bridge {
     inherit (pkgs)
       basedpyright
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
deleted file mode 100644
index 9745dde2205a..000000000000
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
+++ /dev/null
@@ -1,137 +0,0 @@
-{
-  # Basic
-  stdenv,
-  lib,
-  melpaBuild,
-  fetchFromGitHub,
-  symlinkJoin,
-  # Python dependency
-  python3,
-  # Emacs dependencies
-  all-the-icons,
-  # Other dependencies
-  git,
-  nodejs,
-  wmctrl,
-  xdotool,
-  # Updater
-  unstableGitUpdater,
-  # Sub-applications in the framework
-  enabledApps ? [ ],
-}:
-
-let
-
-  appPythonDeps = builtins.map (item: item.eafPythonDeps) enabledApps;
-  appOtherDeps = builtins.map (item: item.eafOtherDeps) enabledApps;
-
-  pythonPackageLists = [
-    (
-      ps: with ps; [
-        epc
-        lxml
-        pyqt6
-        pyqt6-sip
-        pyqt6-webengine
-        sexpdata
-        tld
-      ]
-    )
-  ]
-  ++ appPythonDeps;
-  pythonPkgs = ps: builtins.concatLists (builtins.map (f: f ps) pythonPackageLists);
-  pythonEnv = python3.withPackages pythonPkgs;
-
-  otherPackageLists = [
-    (
-      [
-        git
-        nodejs
-        wmctrl
-      ]
-      ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform xdotool) [ xdotool ]
-    )
-  ]
-  ++ appOtherDeps;
-  otherPkgs = builtins.concatLists (otherPackageLists);
-
-  appsDrv = symlinkJoin {
-    name = "emacs-application-framework-apps";
-    paths = enabledApps;
-  };
-  depsBin = symlinkJoin {
-    name = "emacs-application-framework-deps-bin";
-    paths = otherPkgs;
-  };
-
-in
-
-melpaBuild (finalAttrs: {
-
-  pname = "eaf";
-  version = "0-unstable-2025-08-22";
-
-  src = fetchFromGitHub {
-    owner = "emacs-eaf";
-    repo = "emacs-application-framework";
-    rev = "dc5f6e7fa21a15b5e05c7722c2b8f32158aeab82";
-    hash = "sha256-wWC5Ma9p/k0GLcGpPn7NO0KqkIXmEbaQc7TJ2ImMIr4=";
-  };
-
-  packageRequires = [
-    all-the-icons
-  ];
-
-  postPatch = ''
-    substituteInPlace eaf.el \
-      --replace-fail "\"python.exe\" \"python3\"" \
-                     "\"python.exe\" \"${pythonEnv.interpreter}\""
-  '';
-
-  files = ''
-    ("*.el"
-     "*.py"
-     "applications.json"
-     "core"
-     "extension")
-  '';
-
-  preInstall = ''
-    EMACSLOADPATH="$EMACSLOADPATH:core/"
-  '';
-
-  postInstall = ''
-    LISPDIR=$out/share/emacs/site-lisp/elpa/${finalAttrs.ename}-${finalAttrs.melpaVersion}
-    APPLISPDIR=${appsDrv}/share/emacs/site-lisp/elpa
-    if [ -d $APPLISPDIR ]; then
-      cp -r $APPLISPDIR/. \
-            $LISPDIR/app/
-    fi
-
-    NATDIR=$out/share/emacs/native-lisp
-    APPNATDIR=${appsDrv}/share/emacs/native-lisp
-    if [ -d $APPNATDIR ]; then
-      cp -r $APPNATDIR/. \
-            $NATDIR/
-    fi
-
-    mkdir -p $out/bin/
-    for item in ${depsBin}/bin/*; do
-      # Some symbolic links point to another symbolic link
-      ln -s $(readlink -f $item) \
-            $out/bin/$(basename $item)
-    done
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Extensible framework of Emacs";
-    homepage = "https://github.com/emacs-eaf/emacs-application-framework";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      thattemperature
-    ];
-  };
-
-})
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix
new file mode 100644
index 000000000000..a4bd5c27198e
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/package.nix
@@ -0,0 +1,135 @@
+{
+  # Basic
+  stdenv,
+  lib,
+  melpaBuild,
+  fetchFromGitHub,
+  symlinkJoin,
+  # Python dependency
+  python3,
+  # Emacs dependencies
+  all-the-icons,
+  # Other dependencies
+  nodejs,
+  wmctrl,
+  xdotool,
+  # Updater
+  unstableGitUpdater,
+  # Sub-applications in the framework
+  enabledApps ? [ ],
+}:
+
+let
+
+  appPythonDeps = builtins.map (item: item.eafPythonDeps) enabledApps;
+  appOtherDeps = builtins.map (item: item.eafOtherDeps) enabledApps;
+
+  pythonPackageLists = [
+    (
+      ps: with ps; [
+        epc
+        lxml
+        pyqt6
+        pyqt6-sip
+        pyqt6-webengine
+        sexpdata
+        tld
+      ]
+    )
+  ]
+  ++ appPythonDeps;
+  pythonPkgs = ps: builtins.concatLists (builtins.map (f: f ps) pythonPackageLists);
+  pythonEnv = python3.withPackages pythonPkgs;
+
+  otherPackageLists = [
+    (
+      [
+        nodejs
+        wmctrl
+      ]
+      ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform xdotool) [ xdotool ]
+    )
+  ]
+  ++ appOtherDeps;
+  otherPkgs = builtins.concatLists (otherPackageLists);
+
+  appsDrv = symlinkJoin {
+    name = "emacs-application-framework-apps";
+    paths = enabledApps;
+  };
+  depsBin = symlinkJoin {
+    name = "emacs-application-framework-deps-bin";
+    paths = otherPkgs;
+  };
+
+in
+
+melpaBuild (finalAttrs: {
+
+  pname = "eaf";
+  version = "0-unstable-2025-08-22";
+
+  src = fetchFromGitHub {
+    owner = "emacs-eaf";
+    repo = "emacs-application-framework";
+    rev = "dc5f6e7fa21a15b5e05c7722c2b8f32158aeab82";
+    hash = "sha256-wWC5Ma9p/k0GLcGpPn7NO0KqkIXmEbaQc7TJ2ImMIr4=";
+  };
+
+  packageRequires = [
+    all-the-icons
+  ];
+
+  postPatch = ''
+    substituteInPlace eaf.el \
+      --replace-fail "\"python.exe\" \"python3\"" \
+                     "\"python.exe\" \"${pythonEnv.interpreter}\""
+  '';
+
+  files = ''
+    ("*.el"
+     "*.py"
+     "applications.json"
+     "core"
+     "extension")
+  '';
+
+  preInstall = ''
+    EMACSLOADPATH="$EMACSLOADPATH:core/"
+  '';
+
+  postInstall = ''
+    LISPDIR=$out/share/emacs/site-lisp/elpa/${finalAttrs.ename}-${finalAttrs.melpaVersion}
+    APPLISPDIR=${appsDrv}/share/emacs/site-lisp/elpa
+    if [ -d $APPLISPDIR ]; then
+      cp -r $APPLISPDIR/. \
+            $LISPDIR/app/
+    fi
+
+    NATDIR=$out/share/emacs/native-lisp
+    APPNATDIR=${appsDrv}/share/emacs/native-lisp
+    if [ -d $APPNATDIR ]; then
+      cp -r $APPNATDIR/. \
+            $NATDIR/
+    fi
+
+    mkdir -p $out/bin/
+    for item in ${depsBin}/bin/*; do
+      # Some symbolic links point to another symbolic link
+      ln -s $(readlink -f $item) \
+            $out/bin/$(basename $item)
+    done
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Extensible framework of Emacs";
+    homepage = "https://github.com/emacs-eaf/emacs-application-framework";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      thattemperature
+    ];
+  };
+
+})
