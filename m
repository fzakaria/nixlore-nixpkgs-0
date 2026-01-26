From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] cdist: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:06 +0000
Message-ID: <483842.patch.c3b38dfd06e1@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/c3b38dfd06e1c10330393c2ed3879262aa3050a5
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/cd/cdist/package.nix  | 67 ++++++++++++++++++++++++++++
 pkgs/tools/admin/cdist/default.nix | 70 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 -
 3 files changed, 67 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/cd/cdist/package.nix
 delete mode 100644 pkgs/tools/admin/cdist/default.nix

diff --git a/pkgs/by-name/cd/cdist/package.nix b/pkgs/by-name/cd/cdist/package.nix
new file mode 100644
index 000000000000..893438b6c7ca
--- /dev/null
+++ b/pkgs/by-name/cd/cdist/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitea,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "cdist";
+  version = "7.0.0";
+  format = "setuptools";
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
+
+  src = fetchFromGitea {
+    domain = "code.ungleich.ch";
+    owner = "ungleich-public";
+    repo = "cdist";
+    rev = version;
+    hash = "sha256-lIx0RtGQJdY2e00azI9yS6TV+5pCegpKOOD0dQmgMqA=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    six
+    sphinxHook
+    sphinx-rtd-theme
+  ];
+
+  sphinxRoot = "docs/src";
+
+  # "make man" creates symlinks in docs/src needed by sphinxHook.
+  postPatch = ''
+    echo "VERSION = '$version'" > cdist/version.py
+
+    make man
+  '';
+
+  preConfigure = ''
+    export HOME=/tmp
+  '';
+
+  # Test suite requires either non-chrooted environment or root.
+  #
+  # When "machine_type" explorer figures out that it is running inside
+  # chroot, it assumes that it has enough privileges to escape it.
+  doCheck = false;
+
+  pythonImportsCheck = [ "cdist" ];
+
+  postInstall = ''
+    mkdir -p $out/share
+    mv docs/dist/man $out/share
+  '';
+
+  meta = {
+    description = "Minimalistic configuration management system";
+    homepage = "https://www.sdi.st";
+    changelog = "https://code.ungleich.ch/ungleich-public/cdist/src/tag/${version}/docs/changelog";
+
+    # Mostly. There are still couple types that are gpl3-only.
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kaction ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/tools/admin/cdist/default.nix b/pkgs/tools/admin/cdist/default.nix
deleted file mode 100644
index 239e611e5b6a..000000000000
--- a/pkgs/tools/admin/cdist/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitea,
-  six,
-  sphinxHook,
-  sphinx-rtd-theme,
-}:
-
-buildPythonApplication rec {
-  pname = "cdist";
-  version = "7.0.0";
-  format = "setuptools";
-  outputs = [
-    "out"
-    "man"
-    "doc"
-  ];
-
-  src = fetchFromGitea {
-    domain = "code.ungleich.ch";
-    owner = "ungleich-public";
-    repo = "cdist";
-    rev = version;
-    hash = "sha256-lIx0RtGQJdY2e00azI9yS6TV+5pCegpKOOD0dQmgMqA=";
-  };
-
-  nativeBuildInputs = [
-    six
-    sphinxHook
-    sphinx-rtd-theme
-  ];
-
-  sphinxRoot = "docs/src";
-
-  # "make man" creates symlinks in docs/src needed by sphinxHook.
-  postPatch = ''
-    echo "VERSION = '$version'" > cdist/version.py
-
-    make man
-  '';
-
-  preConfigure = ''
-    export HOME=/tmp
-  '';
-
-  # Test suite requires either non-chrooted environment or root.
-  #
-  # When "machine_type" explorer figures out that it is running inside
-  # chroot, it assumes that it has enough privileges to escape it.
-  doCheck = false;
-
-  pythonImportsCheck = [ "cdist" ];
-
-  postInstall = ''
-    mkdir -p $out/share
-    mv docs/dist/man $out/share
-  '';
-
-  meta = {
-    description = "Minimalistic configuration management system";
-    homepage = "https://www.sdi.st";
-    changelog = "https://code.ungleich.ch/ungleich-public/cdist/src/tag/${version}/docs/changelog";
-
-    # Mostly. There are still couple types that are gpl3-only.
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ kaction ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0acf541c941a..44b34d531d40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2059,8 +2059,6 @@ with pkgs;
 
   davix-copy = davix.override { enableThirdPartyCopy = true; };
 
-  cdist = python3Packages.callPackage ../tools/admin/cdist { };
-
   cemu-ti = qt5.callPackage ../applications/science/math/cemu-ti { };
 
   libceph = ceph.lib;
