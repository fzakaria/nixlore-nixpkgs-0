From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cpeditor: move to by-name
Date: Sat, 02 Aug 2025 17:51:05 +0000
Message-ID: <430427.patch.c3ab7634ed3e@nixpkgs.nixlore.dev>
In-Reply-To: <430427@nixpkgs.nixlore.dev>
References: <430427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430427/commits/c3ab7634ed3e1db54ea2e6cb564025d3ec77bf04
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/cpeditor/default.nix | 51 -------------------
 pkgs/by-name/cp/cpeditor/package.nix          | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/editors/cpeditor/default.nix
 create mode 100644 pkgs/by-name/cp/cpeditor/package.nix

diff --git a/pkgs/applications/editors/cpeditor/default.nix b/pkgs/applications/editors/cpeditor/default.nix
deleted file mode 100644
index b2bccbd997fb..000000000000
--- a/pkgs/applications/editors/cpeditor/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libsForQt5,
-  pkg-config,
-  cmake,
-  ninja,
-  python3,
-  runtimeShell,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cpeditor";
-  version = "7.0.1";
-
-  src = fetchFromGitHub {
-    owner = "cpeditor";
-    repo = "cpeditor";
-    tag = finalAttrs.version;
-    hash = "sha256-t7nn3sO45dOQq5OMWhaseO9XHicQ/1fjukXal5yPMgY";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    libsForQt5.wrapQtAppsHook
-    python3
-  ];
-  buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qttools
-    libsForQt5.syntax-highlighting
-  ];
-
-  postPatch = ''
-    substituteInPlace src/Core/Runner.cpp --replace-fail "/bin/bash" "${runtimeShell}"
-    substituteInPlace dist/linux/cpeditor.desktop --replace-fail 'Exec=/usr/bin/cpeditor' "Exec=cpeditor"
-  '';
-
-  meta = {
-    description = "IDE specially designed for competitive programming";
-    homepage = "https://cpeditor.org";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.rewine ];
-    mainProgram = "cpeditor";
-  };
-})
diff --git a/pkgs/by-name/cp/cpeditor/package.nix b/pkgs/by-name/cp/cpeditor/package.nix
new file mode 100644
index 000000000000..b2bccbd997fb
--- /dev/null
+++ b/pkgs/by-name/cp/cpeditor/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  pkg-config,
+  cmake,
+  ninja,
+  python3,
+  runtimeShell,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cpeditor";
+  version = "7.0.1";
+
+  src = fetchFromGitHub {
+    owner = "cpeditor";
+    repo = "cpeditor";
+    tag = finalAttrs.version;
+    hash = "sha256-t7nn3sO45dOQq5OMWhaseO9XHicQ/1fjukXal5yPMgY";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+    python3
+  ];
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qttools
+    libsForQt5.syntax-highlighting
+  ];
+
+  postPatch = ''
+    substituteInPlace src/Core/Runner.cpp --replace-fail "/bin/bash" "${runtimeShell}"
+    substituteInPlace dist/linux/cpeditor.desktop --replace-fail 'Exec=/usr/bin/cpeditor' "Exec=cpeditor"
+  '';
+
+  meta = {
+    description = "IDE specially designed for competitive programming";
+    homepage = "https://cpeditor.org";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.rewine ];
+    mainProgram = "cpeditor";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2c77a911d2c..d114a1e01d5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11859,8 +11859,6 @@ with pkgs;
 
   copyq = qt6Packages.callPackage ../applications/misc/copyq { };
 
-  cpeditor = callPackage ../applications/editors/cpeditor { };
-
   csound = callPackage ../applications/audio/csound { };
 
   csound-qt = libsForQt5.callPackage ../applications/audio/csound/csound-qt { };
