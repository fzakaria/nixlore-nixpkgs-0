From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] pe-bear: move to pkgs/by-name
Date: Tue, 09 Dec 2025 03:32:36 +0000
Message-ID: <469165.patch.92b8b7f10c12@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/92b8b7f10c12fcf0aadcb1743dea80e3c0cef261
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pe-bear/default.nix | 50 ----------------------
 pkgs/by-name/pe/pe-bear/package.nix        | 49 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 49 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/misc/pe-bear/default.nix
 create mode 100644 pkgs/by-name/pe/pe-bear/package.nix

diff --git a/pkgs/applications/misc/pe-bear/default.nix b/pkgs/applications/misc/pe-bear/default.nix
deleted file mode 100644
index 16fc1b48f442..000000000000
--- a/pkgs/applications/misc/pe-bear/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pe-bear";
-  version = "0.7.1";
-
-  src = fetchFromGitHub {
-    owner = "hasherezade";
-    repo = "pe-bear";
-    rev = "v${version}";
-    hash = "sha256-jWRO0vO601IijFo7nu0SMF8inEXWLzv+Ni1nlJfGqhQ=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-  ];
-
-  meta = with lib; {
-    description = "Portable Executable reversing tool with a friendly GUI";
-    mainProgram = "PE-bear";
-    homepage = "https://hshrzd.wordpress.com/pe-bear/";
-
-    license = [
-      # PE-Bear
-      licenses.gpl2Only
-
-      # Vendored capstone
-      licenses.bsd3
-
-      # Vendored bearparser
-      licenses.bsd2
-    ];
-
-    maintainers = with maintainers; [ blitz ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/pe/pe-bear/package.nix b/pkgs/by-name/pe/pe-bear/package.nix
new file mode 100644
index 000000000000..7a4c51b8a3da
--- /dev/null
+++ b/pkgs/by-name/pe/pe-bear/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pe-bear";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "hasherezade";
+    repo = "pe-bear";
+    rev = "v${version}";
+    hash = "sha256-jWRO0vO601IijFo7nu0SMF8inEXWLzv+Ni1nlJfGqhQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+  ];
+
+  meta = with lib; {
+    description = "Portable Executable reversing tool with a friendly GUI";
+    mainProgram = "PE-bear";
+    homepage = "https://hshrzd.wordpress.com/pe-bear/";
+
+    license = [
+      # PE-Bear
+      licenses.gpl2Only
+
+      # Vendored capstone
+      licenses.bsd3
+
+      # Vendored bearparser
+      licenses.bsd2
+    ];
+
+    maintainers = with maintainers; [ blitz ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90710a5cb6ad..6397d4daa346 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -504,8 +504,6 @@ with pkgs;
 
   prefer-remote-fetch = import ../build-support/prefer-remote-fetch;
 
-  pe-bear = libsForQt5.callPackage ../applications/misc/pe-bear { };
-
   magika = with python3Packages; toPythonApplication magika;
 
   mysql-shell = mysql-shell_8;
