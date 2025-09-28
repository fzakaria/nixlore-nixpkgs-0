From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] wip
Date: Sun, 28 Sep 2025 16:08:05 +0000
Message-ID: <446934.patch.f131a2da75fb@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/f131a2da75fb4b1381c7faeb67b94663e261bc00
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ponytail/default.nix       | 36 +++++++++++++++++++
 .../python-modules/ponytail/package.nix       | 36 -------------------
 2 files changed, 36 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/development/python-modules/ponytail/default.nix
 delete mode 100644 pkgs/development/python-modules/ponytail/package.nix

diff --git a/pkgs/development/python-modules/ponytail/default.nix b/pkgs/development/python-modules/ponytail/default.nix
new file mode 100644
index 000000000000..77613b3900e8
--- /dev/null
+++ b/pkgs/development/python-modules/ponytail/default.nix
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
diff --git a/pkgs/development/python-modules/ponytail/package.nix b/pkgs/development/python-modules/ponytail/package.nix
deleted file mode 100644
index 77613b3900e8..000000000000
--- a/pkgs/development/python-modules/ponytail/package.nix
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
