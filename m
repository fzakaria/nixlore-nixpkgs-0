From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diff-pdf: migrate to by-name
Date: Fri, 06 Mar 2026 08:44:43 +0000
Message-ID: <497136.patch.b571bcb9b7ed@nixpkgs.nixlore.dev>
In-Reply-To: <497136@nixpkgs.nixlore.dev>
References: <497136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497136/commits/b571bcb9b7edcd49c0f71fadde6ae5d4b7c12610
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/diff-pdf/default.nix | 45 ---------------------
 pkgs/by-name/di/diff-pdf/package.nix        | 45 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 45 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/misc/diff-pdf/default.nix
 create mode 100644 pkgs/by-name/di/diff-pdf/package.nix

diff --git a/pkgs/applications/misc/diff-pdf/default.nix b/pkgs/applications/misc/diff-pdf/default.nix
deleted file mode 100644
index c4b9d33aed63..000000000000
--- a/pkgs/applications/misc/diff-pdf/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  pkg-config,
-  cairo,
-  poppler,
-  wxGTK,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "diff-pdf";
-  version = "0.5.2";
-
-  src = fetchFromGitHub {
-    owner = "vslavik";
-    repo = "diff-pdf";
-    rev = "v${version}";
-    sha256 = "sha256-6aKF3Xqp/1BoHEiZVZJSemTjn5Qwwr3QyhsXOIjTr08=";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    pkg-config
-  ];
-  buildInputs = [
-    cairo
-    poppler
-    wxGTK
-  ];
-
-  preConfigure = "./bootstrap";
-
-  meta = {
-    homepage = "https://vslavik.github.io/diff-pdf/";
-    description = "Simple tool for visually comparing two PDF files";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-    mainProgram = "diff-pdf";
-  };
-}
diff --git a/pkgs/by-name/di/diff-pdf/package.nix b/pkgs/by-name/di/diff-pdf/package.nix
new file mode 100644
index 000000000000..b0e258f82e63
--- /dev/null
+++ b/pkgs/by-name/di/diff-pdf/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf,
+  automake,
+  pkg-config,
+  cairo,
+  poppler,
+  wxwidgets_3_2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "diff-pdf";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "vslavik";
+    repo = "diff-pdf";
+    rev = "v${version}";
+    sha256 = "sha256-6aKF3Xqp/1BoHEiZVZJSemTjn5Qwwr3QyhsXOIjTr08=";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    pkg-config
+  ];
+  buildInputs = [
+    cairo
+    poppler
+    wxwidgets_3_2
+  ];
+
+  preConfigure = "./bootstrap";
+
+  meta = {
+    homepage = "https://vslavik.github.io/diff-pdf/";
+    description = "Simple tool for visually comparing two PDF files";
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+    mainProgram = "diff-pdf";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 803a078e5245..b8bc5e466ab7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10232,10 +10232,6 @@ with pkgs;
 
   diffpdf = libsForQt5.callPackage ../applications/misc/diffpdf { };
 
-  diff-pdf = callPackage ../applications/misc/diff-pdf {
-    wxGTK = wxwidgets_3_2;
-  };
-
   mypaint-brushes1 = callPackage ../development/libraries/mypaint-brushes/1.0.nix { };
 
   mypaint-brushes = callPackage ../development/libraries/mypaint-brushes { };
