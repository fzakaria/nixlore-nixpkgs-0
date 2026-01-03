From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] retext: migrate to by-name
Date: Sat, 03 Jan 2026 01:41:53 +0000
Message-ID: <476463.patch.fa581fb67486@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/fa581fb67486c5910177d79d4115b441f0899409
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/retext/default.nix | 105 -------------------
 pkgs/by-name/re/retext/package.nix           | 102 ++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 102 insertions(+), 107 deletions(-)
 delete mode 100644 pkgs/applications/editors/retext/default.nix
 create mode 100644 pkgs/by-name/re/retext/package.nix

diff --git a/pkgs/applications/editors/retext/default.nix b/pkgs/applications/editors/retext/default.nix
deleted file mode 100644
index 5bd6ace5f54f..000000000000
--- a/pkgs/applications/editors/retext/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  python3,
-  fetchzip,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-  qtbase,
-  qttools,
-  qtsvg,
-  buildEnv,
-  aspellDicts,
-  # Use `lib.collect lib.isDerivation aspellDicts;` to make all dictionaries
-  # available.
-  enchantAspellDicts ? with aspellDicts; [
-    en
-    en-computers
-  ],
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "retext";
-  version = "8.1.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "retext-project";
-    repo = "retext";
-    tag = version;
-    hash = "sha256-npQ1eVb2iyswbqxi262shC9u/g9oE0ofkLbisFgqQM4=";
-  };
-
-  toolbarIcons = fetchzip {
-    url = "https://github.com/retext-project/retext/archive/icons.zip";
-    hash = "sha256-nqKAUg9nTzGPPxr80KTn6JX9JgCUJwpcwp8aOIlcxPY=";
-  };
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    qttools.dev
-  ];
-
-  buildInputs = [
-    qtbase
-    qtsvg
-  ];
-
-  dependencies = with python3.pkgs; [
-    chardet
-    docutils
-    markdown
-    markups
-    pyenchant
-    pygments
-    pyqt6
-    pyqt6-webengine
-  ];
-
-  # disable wheel check
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "self.root and self.root.endswith('/wheel')" "False"
-  '';
-
-  preConfigure = ''
-    lrelease ReText/locale/*.ts
-  '';
-
-  # prevent double wrapping
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-    makeWrapperArgs+=(
-      "--set" "ASPELL_CONF" "dict-dir ${
-        buildEnv {
-          name = "aspell-all-dicts";
-          paths = map (path: "${path}/lib/aspell") enchantAspellDicts;
-        }
-      }"
-    )
-
-    cp ${toolbarIcons}/* $out/${python3.pkgs.python.sitePackages}/ReText/icons
-
-    substituteInPlace $out/share/applications/me.mitya57.ReText.desktop \
-      --replace-fail "Exec=retext-${version}.data/scripts/retext %F" "Exec=retext %F" \
-      --replace-fail "Icon=./ReText/icons/retext.svg" "Icon=retext"
-  '';
-
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "ReText"
-  ];
-
-  meta = {
-    description = "Editor for Markdown and reStructuredText";
-    homepage = "https://github.com/retext-project/retext/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ klntsky ];
-    platforms = lib.platforms.unix;
-    mainProgram = "retext";
-  };
-}
diff --git a/pkgs/by-name/re/retext/package.nix b/pkgs/by-name/re/retext/package.nix
new file mode 100644
index 000000000000..1bf3d35234bb
--- /dev/null
+++ b/pkgs/by-name/re/retext/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  python3Packages,
+  fetchzip,
+  fetchFromGitHub,
+  qt6,
+  buildEnv,
+  aspellDicts,
+  # Use `lib.collect lib.isDerivation aspellDicts;` to make all dictionaries
+  # available.
+  enchantAspellDicts ? with aspellDicts; [
+    en
+    en-computers
+  ],
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "retext";
+  version = "8.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "retext-project";
+    repo = "retext";
+    tag = version;
+    hash = "sha256-npQ1eVb2iyswbqxi262shC9u/g9oE0ofkLbisFgqQM4=";
+  };
+
+  toolbarIcons = fetchzip {
+    url = "https://github.com/retext-project/retext/archive/icons.zip";
+    hash = "sha256-nqKAUg9nTzGPPxr80KTn6JX9JgCUJwpcwp8aOIlcxPY=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    qt6.qttools.dev
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtsvg
+  ];
+
+  dependencies = with python3Packages; [
+    chardet
+    docutils
+    markdown
+    markups
+    pyenchant
+    pygments
+    pyqt6
+    pyqt6-webengine
+  ];
+
+  # disable wheel check
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "self.root and self.root.endswith('/wheel')" "False"
+  '';
+
+  preConfigure = ''
+    lrelease ReText/locale/*.ts
+  '';
+
+  # prevent double wrapping
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeWrapperArgs+=(
+      "--set" "ASPELL_CONF" "dict-dir ${
+        buildEnv {
+          name = "aspell-all-dicts";
+          paths = map (path: "${path}/lib/aspell") enchantAspellDicts;
+        }
+      }"
+    )
+
+    cp ${toolbarIcons}/* $out/${python3Packages.python.sitePackages}/ReText/icons
+
+    substituteInPlace $out/share/applications/me.mitya57.ReText.desktop \
+      --replace-fail "Exec=retext-${version}.data/scripts/retext %F" "Exec=retext %F" \
+      --replace-fail "Icon=./ReText/icons/retext.svg" "Icon=retext"
+  '';
+
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "ReText"
+  ];
+
+  meta = {
+    description = "Editor for Markdown and reStructuredText";
+    homepage = "https://github.com/retext-project/retext/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ klntsky ];
+    platforms = lib.platforms.unix;
+    mainProgram = "retext";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2129725b48b2..d232b88e9c88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3485,8 +3485,6 @@ with pkgs;
 
   ratarmount = with python3Packages; toPythonApplication ratarmount;
 
-  retext = qt6Packages.callPackage ../applications/editors/retext { };
-
   inherit (callPackage ../tools/security/rekor { })
     rekor-cli
     rekor-server
