From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] instaloader: migrate to by-name
Date: Mon, 14 Jul 2025 15:37:17 +0000
Message-ID: <425127.patch.31c1369438d1@nixpkgs.nixlore.dev>
In-Reply-To: <425127@nixpkgs.nixlore.dev>
References: <425127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425127/commits/31c1369438d1b8ca8d3aff30b8f9694ca6a45328
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Apply suggestion from @Aleksanaa

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/by-name/in/instaloader/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/by-name/in/instaloader/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

instaloader: format with treefmt
---
 pkgs/by-name/in/instaloader/package.nix | 37 +++++++++++++++++++++
 pkgs/tools/misc/instaloader/default.nix | 43 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 37 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/in/instaloader/package.nix
 delete mode 100644 pkgs/tools/misc/instaloader/default.nix

diff --git a/pkgs/by-name/in/instaloader/package.nix b/pkgs/by-name/in/instaloader/package.nix
new file mode 100644
index 000000000000..60d9ec1ed193
--- /dev/null
+++ b/pkgs/by-name/in/instaloader/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "instaloader";
+  version = "4.14.2";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "instaloader";
+    repo = "instaloader";
+    tag = "v${version}";
+    hash = "sha256-q5/lZ+BHnrod0vG/ZJw/5iJRKKaP3Gbns5yaZH0P2rE=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = [
+    python3Packages.requests
+    python3Packages.sphinx
+  ];
+
+  pythonImportsCheck = [ "instaloader" ];
+
+  meta = {
+    homepage = "https://instaloader.github.io/";
+    description = "Download pictures (or videos) along with their captions and other metadata from Instagram";
+    maintainers = with lib.maintainers; [ creator54 ];
+    license = lib.licenses.mit;
+    mainProgram = "instaloader";
+  };
+}
diff --git a/pkgs/tools/misc/instaloader/default.nix b/pkgs/tools/misc/instaloader/default.nix
deleted file mode 100644
index bad52de30dd2..000000000000
--- a/pkgs/tools/misc/instaloader/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  pythonOlder,
-  fetchFromGitHub,
-  setuptools,
-  sphinx,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "instaloader";
-  version = "4.14.2";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "instaloader";
-    repo = "instaloader";
-    tag = "v${version}";
-    sha256 = "sha256-q5/lZ+BHnrod0vG/ZJw/5iJRKKaP3Gbns5yaZH0P2rE=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [
-    requests
-    sphinx
-  ];
-
-  pythonImportsCheck = [ "instaloader" ];
-
-  meta = with lib; {
-    homepage = "https://instaloader.github.io/";
-    description = "Download pictures (or videos) along with their captions and other metadata from Instagram";
-    maintainers = with maintainers; [ creator54 ];
-    license = licenses.mit;
-    mainProgram = "instaloader";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 785dbf474368..af6e7a822fca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14776,8 +14776,6 @@ with pkgs;
 
   ibmcloud-cli = callPackage ../tools/admin/ibmcloud-cli { stdenv = stdenvNoCC; };
 
-  instaloader = python3Packages.callPackage ../tools/misc/instaloader { };
-
   iortcw = callPackage ../games/iortcw { };
   # used as base package for iortcw forks
   iortcw_sp = callPackage ../games/iortcw/sp.nix { };
