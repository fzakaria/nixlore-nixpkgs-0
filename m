From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-annex-metadata-gui: migrate to by-name
Date: Mon, 02 Mar 2026 14:13:20 +0000
Message-ID: <495846.patch.a4382f4b412e@nixpkgs.nixlore.dev>
In-Reply-To: <495846@nixpkgs.nixlore.dev>
References: <495846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495846/commits/a4382f4b412e47d304adfaf2d64e0f2517c374f8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-annex-metadata-gui/default.nix        | 48 -------------------
 .../gi/git-annex-metadata-gui/package.nix     | 46 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ---
 3 files changed, 46 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-annex-metadata-gui/default.nix
 create mode 100644 pkgs/by-name/gi/git-annex-metadata-gui/package.nix

diff --git a/pkgs/applications/version-management/git-annex-metadata-gui/default.nix b/pkgs/applications/version-management/git-annex-metadata-gui/default.nix
deleted file mode 100644
index d92ee4662222..000000000000
--- a/pkgs/applications/version-management/git-annex-metadata-gui/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  pyqt5,
-  qt5,
-  git-annex-adapter,
-}:
-
-buildPythonApplication rec {
-  pname = "git-annex-metadata-gui";
-  version = "0.2.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "alpernebbi";
-    repo = "git-annex-metadata-gui";
-    rev = "v${version}";
-    sha256 = "03kch67k0q9lcs817906g864wwabkn208aiqvbiyqp1qbg99skam";
-  };
-
-  prePatch = ''
-    substituteInPlace setup.py --replace "'PyQt5', " ""
-  '';
-
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  propagatedBuildInputs = [
-    pyqt5
-    git-annex-adapter
-  ];
-
-  meta = {
-    homepage = "https://github.com/alpernebbi/git-annex-metadata-gui";
-    description = "Graphical interface for git-annex metadata commands";
-    mainProgram = "git-annex-metadata-gui";
-    maintainers = with lib.maintainers; [
-      dotlambda
-      matthiasbeyer
-    ];
-    license = lib.licenses.gpl3Plus;
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/by-name/gi/git-annex-metadata-gui/package.nix b/pkgs/by-name/gi/git-annex-metadata-gui/package.nix
new file mode 100644
index 000000000000..e5ad93ce0e2c
--- /dev/null
+++ b/pkgs/by-name/gi/git-annex-metadata-gui/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  qt5,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "git-annex-metadata-gui";
+  version = "0.2.0";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "alpernebbi";
+    repo = "git-annex-metadata-gui";
+    rev = "v${version}";
+    sha256 = "03kch67k0q9lcs817906g864wwabkn208aiqvbiyqp1qbg99skam";
+  };
+
+  prePatch = ''
+    substituteInPlace setup.py --replace "'PyQt5', " ""
+  '';
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  propagatedBuildInputs = [
+    python3Packages.pyqt5
+    python3Packages.git-annex-adapter
+  ];
+
+  meta = {
+    homepage = "https://github.com/alpernebbi/git-annex-metadata-gui";
+    description = "Graphical interface for git-annex metadata commands";
+    mainProgram = "git-annex-metadata-gui";
+    maintainers = with lib.maintainers; [
+      dotlambda
+      matthiasbeyer
+    ];
+    license = lib.licenses.gpl3Plus;
+    platforms = with lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7dd32a0c162..ec1ab7b3f31b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1123,12 +1123,6 @@ with pkgs;
 
   github-cli = gh;
 
-  git-annex-metadata-gui =
-    libsForQt5.callPackage ../applications/version-management/git-annex-metadata-gui
-      {
-        inherit (python3Packages) buildPythonApplication pyqt5 git-annex-adapter;
-      };
-
   git-annex-remote-dbx = callPackage ../applications/version-management/git-annex-remote-dbx {
     inherit (python3Packages)
       buildPythonApplication
