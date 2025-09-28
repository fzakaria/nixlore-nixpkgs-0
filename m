From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] wip
Date: Sun, 28 Sep 2025 16:08:04 +0000
Message-ID: <446934.patch.075e54fbd1f1@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/075e54fbd1f1a3fbbf39deb3ceaf434593e80e3c
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/ponytail/package.nix          | 36 -------------------
 .../python-modules/ponytail/package.nix       | 36 +++++++++++++++++++
 2 files changed, 36 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/po/ponytail/package.nix
 create mode 100644 pkgs/development/python-modules/ponytail/package.nix

diff --git a/pkgs/by-name/po/ponytail/package.nix b/pkgs/by-name/po/ponytail/package.nix
deleted file mode 100644
index 77613b3900e8..000000000000
--- a/pkgs/by-name/po/ponytail/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  python,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "ponytail";
-  version = "0.0.12-dev";
-  pyproject = true;
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "ofourdan";
-    repo = "gnome-ponytail-daemon";
-    rev = "9dd3bda1816de216219232b8f6baec9f2d423ec6";
-    hash = "sha256-0DvrYN/UP7SFNcVeh+3nuBUumiizFS+TAjFApu1oIIM=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  propagatedBuildInputs = [
-  ];
-
-  meta = with lib; {
-    description = "Sort of a bridge for dogtail for GNOME on Wayland";
-    mainProgram = "gnome-ponytail-daemo";
-    homepage = "https://gitlab.gnome.org/ofourdan/gnome-ponytail-daemon";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ];
-  };
-}
diff --git a/pkgs/development/python-modules/ponytail/package.nix b/pkgs/development/python-modules/ponytail/package.nix
new file mode 100644
index 000000000000..77613b3900e8
--- /dev/null
+++ b/pkgs/development/python-modules/ponytail/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  python,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ponytail";
+  version = "0.0.12-dev";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "ofourdan";
+    repo = "gnome-ponytail-daemon";
+    rev = "9dd3bda1816de216219232b8f6baec9f2d423ec6";
+    hash = "sha256-0DvrYN/UP7SFNcVeh+3nuBUumiizFS+TAjFApu1oIIM=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+  ];
+
+  meta = with lib; {
+    description = "Sort of a bridge for dogtail for GNOME on Wayland";
+    mainProgram = "gnome-ponytail-daemo";
+    homepage = "https://gitlab.gnome.org/ofourdan/gnome-ponytail-daemon";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ ];
+  };
+}
