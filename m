From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] python3Packages.sphinxcontrib-video: init at 0.4.2
Date: Sat, 05 Dec 2026 10:00:52 +0000
Message-ID: <597870.patch.32eff3eae673@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/32eff3eae6737ad4c8a6d0bf2d7a65820e59f08f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../sphinxcontrib-video/default.nix           | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/sphinxcontrib-video/default.nix

diff --git a/pkgs/development/python-modules/sphinxcontrib-video/default.nix b/pkgs/development/python-modules/sphinxcontrib-video/default.nix
new file mode 100644
index 000000000000..3ce9941b72de
--- /dev/null
+++ b/pkgs/development/python-modules/sphinxcontrib-video/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  sphinx,
+  mypy,
+  nox,
+  pre-commit,
+  pydata-sphinx-theme,
+  sphinx-design,
+  beautifulsoup4,
+  defusedxml,
+  pytest,
+  pytest-cov,
+  pytest-regressions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sphinxcontrib-video";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sphinx-contrib";
+    repo = "video";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h/k9P9fVcVVwO/6rPSGsspRhbn3eTHP7HkzjghJXVHU=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    sphinx
+  ];
+
+  optional-dependencies = {
+    dev = [
+      mypy
+      nox
+      pre-commit
+    ];
+    doc = [
+      pydata-sphinx-theme
+      sphinx-design
+    ];
+  };
+
+  nativeCheckInputs = [
+    beautifulsoup4
+    defusedxml
+    pytest
+    pytest-cov
+    pytest-regressions
+  ];
+
+  pythonImportsCheck = [
+    "sphinxcontrib.video"
+  ];
+
+  meta = {
+    description = "A sphinx plugin that enables embedding of HTML5 videos";
+    homepage = "https://github.com/sphinx-contrib/video";
+    changelog = "https://github.com/sphinx-contrib/video/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b1c21a9dd1e..17054a418b8f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20183,6 +20183,8 @@ self: super: with self; {
 
   sphinxcontrib-tikz = callPackage ../development/python-modules/sphinxcontrib-tikz { };
 
+  sphinxcontrib-video = callPackage ../development/python-modules/sphinxcontrib-video { };
+
   sphinxcontrib-wavedrom = callPackage ../development/python-modules/sphinxcontrib-wavedrom { };
 
   sphinxcontrib-websupport = callPackage ../development/python-modules/sphinxcontrib-websupport { };
