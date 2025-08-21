From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] wikicurses: move to by-name
Date: Thu, 21 Aug 2025 08:34:08 +0000
Message-ID: <435514.patch.db64e45c901b@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/db64e45c901b36149edc8883cc6723e2fe1c8678
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wikicurses/default.nix | 50 -------------------
 pkgs/by-name/wi/wikicurses/package.nix        | 50 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 50 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/applications/misc/wikicurses/default.nix
 create mode 100644 pkgs/by-name/wi/wikicurses/package.nix

diff --git a/pkgs/applications/misc/wikicurses/default.nix b/pkgs/applications/misc/wikicurses/default.nix
deleted file mode 100644
index 4d977477108d..000000000000
--- a/pkgs/applications/misc/wikicurses/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  pythonPackages,
-  installShellFiles,
-}:
-
-pythonPackages.buildPythonApplication rec {
-  version = "1.4";
-  format = "setuptools";
-  pname = "wikicurses";
-
-  src = fetchFromGitHub {
-    owner = "ids1024";
-    repo = "wikicurses";
-    rev = "v${version}";
-    sha256 = "0f14s4qx3q5pr5vn460c34b5mbz2xs62d8ljs3kic8gmdn8x2knm";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  propagatedBuildInputs = with pythonPackages; [
-    urwid
-    beautifulsoup4
-    lxml
-  ];
-
-  postInstall = ''
-    installManPage wikicurses.1 wikicurses.conf.5
-  '';
-
-  doCheck = false;
-
-  meta = {
-    description = "Simple curses interface for MediaWiki sites such as Wikipedia";
-    mainProgram = "wikicurses";
-    homepage = "https://github.com/ids1024/wikicurses/";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ pSub ];
-  };
-
-}
diff --git a/pkgs/by-name/wi/wikicurses/package.nix b/pkgs/by-name/wi/wikicurses/package.nix
new file mode 100644
index 000000000000..20aaf72be207
--- /dev/null
+++ b/pkgs/by-name/wi/wikicurses/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  installShellFiles,
+}:
+
+python3Packages.buildPythonApplication rec {
+  version = "1.4";
+  format = "setuptools";
+  pname = "wikicurses";
+
+  src = fetchFromGitHub {
+    owner = "ids1024";
+    repo = "wikicurses";
+    rev = "v${version}";
+    sha256 = "0f14s4qx3q5pr5vn460c34b5mbz2xs62d8ljs3kic8gmdn8x2knm";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    urwid
+    beautifulsoup4
+    lxml
+  ];
+
+  postInstall = ''
+    installManPage wikicurses.1 wikicurses.conf.5
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "Simple curses interface for MediaWiki sites such as Wikipedia";
+    mainProgram = "wikicurses";
+    homepage = "https://github.com/ids1024/wikicurses/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ pSub ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bba4e77c80a5..6497914c98ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15783,10 +15783,6 @@ with pkgs;
 
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
-  wikicurses = callPackage ../applications/misc/wikicurses {
-    pythonPackages = python3Packages;
-  };
-
   winePackagesFor =
     wineBuild:
     lib.makeExtensible (
