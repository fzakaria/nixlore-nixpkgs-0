From: =?utf-8?q?Fran=C3=A7ois_Chaix?= <francois@chaix.fr.eu.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tooi: init at 0.27.0
Date: Wed, 26 Aug 2026 19:11:24 +0000
Message-ID: <556810.patch.d584ddaa2691@nixpkgs.nixlore.dev>
In-Reply-To: <556810@nixpkgs.nixlore.dev>
References: <556810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556810/commits/d584ddaa26916cd41ba34af38f544683d19f1b1b
X-GitHub-Login: fchaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tooi is a text-based user interface for Mastodon, Pleroma and friends.
This also inits textual-fspicker since it's a dependency of tooi and not
yet packaged.

Co-authored-by: 2kybe3 <kybe@kybe.xyz>
---
 pkgs/by-name/to/tooi/package.nix              | 55 +++++++++++++++++++
 .../textual-fspicker/default.nix              | 37 +++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/to/tooi/package.nix
 create mode 100644 pkgs/development/python-modules/textual-fspicker/default.nix

diff --git a/pkgs/by-name/to/tooi/package.nix b/pkgs/by-name/to/tooi/package.nix
new file mode 100644
index 000000000000..e933e16e7acd
--- /dev/null
+++ b/pkgs/by-name/to/tooi/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromCodeberg,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tooi";
+  version = "0.27.0";
+  pyproject = true;
+
+  src = fetchFromCodeberg {
+    owner = "ihabunek";
+    repo = "tooi";
+    tag = finalAttrs.version;
+    hash = "sha256-FEVLGDkYFOvbhXFMq+a2Qoc5o0AUUojyQEW5J4uNIEk=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    aiodns
+    aiohttp
+    beautifulsoup4
+    certifi
+    click
+    html2text
+    markdown-it-py
+    platformdirs
+    pydantic
+    rich
+    textual
+    textual-fspicker
+    textual-image
+    tomlkit
+    typing-extensions
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "tooi" ];
+
+  meta = {
+    description = "Text-based user interface for Mastodon, Pleroma and friends";
+    mainProgram = "tooi";
+    homepage = "https://codeberg.org/ihabunek/tooi";
+    changelog = "https://codeberg.org/ihabunek/tooi/src/tag/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kybe236 ];
+  };
+})
diff --git a/pkgs/development/python-modules/textual-fspicker/default.nix b/pkgs/development/python-modules/textual-fspicker/default.nix
new file mode 100644
index 000000000000..faa57568d36e
--- /dev/null
+++ b/pkgs/development/python-modules/textual-fspicker/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  uv-build,
+  textual,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "textual-fspicker";
+  version = "1.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "textual_fspicker";
+    hash = "sha256-RiYI2+ahTt/2efxhFq3c8oj0p5+OT//SQPnOLKr55lU=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [ textual ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "textual_fspicker" ];
+
+  meta = {
+    description = "Textual widget library for picking things in the filesystem";
+    homepage = "https://github.com/davep/textual-fspicker";
+    changelog = "https://github.com/davep/textual-fspicker/blob/v${finalAttrs.version}/ChangeLog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kybe236 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8754ca54bb20..b9c2adf4f939 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20600,6 +20600,8 @@ self: super: with self; {
 
   textual-fastdatatable = callPackage ../development/python-modules/textual-fastdatatable { };
 
+  textual-fspicker = callPackage ../development/python-modules/textual-fspicker { };
+
   textual-image = callPackage ../development/python-modules/textual-image { };
 
   textual-plotext = callPackage ../development/python-modules/textual-plotext { };
