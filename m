From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.findus: init at 1.14.1
Date: Thu, 25 Sep 2025 08:49:53 +0000
Message-ID: <445979.patch.4ec5d07aa334@nixpkgs.nixlore.dev>
In-Reply-To: <445979@nixpkgs.nixlore.dev>
References: <445979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445979/commits/4ec5d07aa334cce71f9ba8b6b56d81c04e4ccd86
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/findus/package.nix            |  3 +
 .../python-modules/findus/default.nix         | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/fi/findus/package.nix
 create mode 100644 pkgs/development/python-modules/findus/default.nix

diff --git a/pkgs/by-name/fi/findus/package.nix b/pkgs/by-name/fi/findus/package.nix
new file mode 100644
index 000000000000..6e2b951648b1
--- /dev/null
+++ b/pkgs/by-name/fi/findus/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.findus
diff --git a/pkgs/development/python-modules/findus/default.nix b/pkgs/development/python-modules/findus/default.nix
new file mode 100644
index 000000000000..ca7fbe7ddeb8
--- /dev/null
+++ b/pkgs/development/python-modules/findus/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  adafruit-ampy,
+  pyserial,
+  plotly,
+  pandas,
+  dash,
+  dash-bootstrap-components,
+  dash-ag-grid,
+  matplotlib,
+  scipy,
+  twine,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "findus";
+  version = "1.14.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MKesenheimer";
+    repo = "fault-injection-library";
+    tag = finalAttrs.version;
+    hash = "sha256-9jhTzC6XBxmYR8yjwRb/uUARgjmB4WM6WoWmy2aNRbI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    adafruit-ampy
+    pyserial
+    plotly
+    pandas
+    dash
+    dash-bootstrap-components
+    dash-ag-grid
+    matplotlib
+    scipy
+    twine
+  ];
+
+  pythonImportsCheck = [ "findus" ];
+
+  meta = {
+    description = "Python library to perform fault-injection attacks on microcontrollers";
+    homepage = "https://github.com/MKesenheimer/fault-injection-library";
+    changelog = "https://github.com/MKesenheimer/fault-injection-library/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ felbinger ];
+    mainProgram = "analyzer";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d310091bf19d..5e7b12fa5453 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5624,6 +5624,8 @@ self: super: with self; {
 
   findspark = callPackage ../development/python-modules/findspark { };
 
+  findus = callPackage ../development/python-modules/findus { };
+
   finetuning-scheduler = callPackage ../development/python-modules/finetuning-scheduler { };
 
   fing-agent-api = callPackage ../development/python-modules/fing-agent-api { };
