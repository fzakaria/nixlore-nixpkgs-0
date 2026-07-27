From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-notifier: rename from pynotifier
Date: Mon, 27 Jul 2026 14:06:57 +0000
Message-ID: <546311.patch.f6ce7a4d4e33@nixpkgs.nixlore.dev>
In-Reply-To: <546311@nixpkgs.nixlore.dev>
References: <546311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546311/commits/f6ce7a4d4e3309477f02f9f90685f744dac92e99
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/338581168

matches https://pypi.org/project/py-notifier/
---
 .../python-modules/py-notifier/default.nix    | 41 +++++++++++++++++++
 .../python-modules/pynotifier/default.nix     | 41 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 44 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/python-modules/py-notifier/default.nix
 delete mode 100644 pkgs/development/python-modules/pynotifier/default.nix

diff --git a/pkgs/development/python-modules/py-notifier/default.nix b/pkgs/development/python-modules/py-notifier/default.nix
new file mode 100644
index 000000000000..b2a989e02e3a
--- /dev/null
+++ b/pkgs/development/python-modules/py-notifier/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  libnotify,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "py-notifier";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "YuriyLisovskiy";
+    repo = "pynotifier";
+    rev = version;
+    hash = "sha256-xS3hH3cyqgDD7uoWkIYXpQAh7SN7XJ/qMfB0Vq5bva0=";
+  };
+
+  postPatch = ''
+    substituteInPlace pynotifier/backends/platform/linux.py \
+      --replace-fail \
+        'shutil.which("notify-send")' \
+        '"${lib.getExe' libnotify "notify-send"}"'
+  '';
+
+  nativeBuildInputs = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "pynotifier" ];
+
+  meta = {
+    description = "Module for sending notifications";
+    homepage = "https://github.com/YuriyLisovskiy/pynotifier";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/development/python-modules/pynotifier/default.nix b/pkgs/development/python-modules/pynotifier/default.nix
deleted file mode 100644
index cfdce46a30fb..000000000000
--- a/pkgs/development/python-modules/pynotifier/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  libnotify,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "pynotifier";
-  version = "0.5.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "YuriyLisovskiy";
-    repo = "pynotifier";
-    rev = version;
-    hash = "sha256-xS3hH3cyqgDD7uoWkIYXpQAh7SN7XJ/qMfB0Vq5bva0=";
-  };
-
-  postPatch = ''
-    substituteInPlace pynotifier/backends/platform/linux.py \
-      --replace-fail \
-        'shutil.which("notify-send")' \
-        '"${lib.getExe' libnotify "notify-send"}"'
-  '';
-
-  nativeBuildInputs = [ setuptools ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "pynotifier" ];
-
-  meta = {
-    description = "Module for sending notifications";
-    homepage = "https://github.com/YuriyLisovskiy/pynotifier";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pbsds ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 75eb24c0f3b4..1cd3a313e950 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -498,6 +498,7 @@ mapAliases {
   PyMVGLive = throw "'PyMVGLive' has been renamed to/replaced by 'pymvglive'"; # Converted to throw 2025-10-29
   pymyq = throw "'pymyq' has been renamed to/replaced by 'python-myq'"; # Converted to throw 2025-10-29
   pymystem3 = throw "'pymystem3' has been removed because it is broken and unmaintained"; # Added 2026-04-19
+  pynotifier = py-notifier; # Added 2026-07-27
   pyobject = throw "'pyobject' has been removed because it was only supporting python 2"; # Added 2026-01-24
   pyownet = throw "pyownet was removed because Home Assistant switched to aio-ownet"; # added 2025-10-31
   pypcap = throw "pypcap has been removed because it is broken and unmaintained upstream."; # added 2025-06-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2fab74470676..69c129e3a779 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13922,6 +13922,8 @@ self: super: with self; {
 
   py-nightscout = callPackage ../development/python-modules/py-nightscout { };
 
+  py-notifier = callPackage ../development/python-modules/py-notifier { };
+
   py-nymta = callPackage ../development/python-modules/py-nymta { };
 
   py-ocsf-models = callPackage ../development/python-modules/py-ocsf-models { };
@@ -15199,8 +15201,6 @@ self: super: with self; {
 
   pynordpool = callPackage ../development/python-modules/pynordpool { };
 
-  pynotifier = callPackage ../development/python-modules/pynotifier { };
-
   pynput = callPackage ../development/python-modules/pynput { };
 
   pynputfix = callPackage ../development/python-modules/pynputfix { };
