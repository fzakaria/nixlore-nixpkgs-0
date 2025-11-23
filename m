From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cec: init at 0.2.8
Date: Sun, 23 Nov 2025 22:14:03 +0000
Message-ID: <464399.patch.08c90cc46c84@nixpkgs.nixlore.dev>
In-Reply-To: <464399@nixpkgs.nixlore.dev>
References: <464399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464399/commits/08c90cc46c84d7337f310fb6120207f863df2da8
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cec/default.nix            | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/cec/default.nix

diff --git a/pkgs/development/python-modules/cec/default.nix b/pkgs/development/python-modules/cec/default.nix
new file mode 100644
index 000000000000..afdbf0f869c8
--- /dev/null
+++ b/pkgs/development/python-modules/cec/default.nix
@@ -0,0 +1,38 @@
+{
+  libcec,
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "cec";
+  version = "0.2.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "trainman419";
+    repo = "python-cec";
+    tag = finalAttrs.version;
+    hash = "sha256-Y7XjSRT+mxsgTj5IXkOqLNpBMs5alUnJvGQU4yfR3Vw=";
+  };
+
+  buildInputs = [
+    libcec.dev
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "cec"
+  ];
+
+  meta = {
+    description = "Control your TV, reciever and other CEC-compliant HDMI devices from a python script on a computer";
+    homepage = "https://github.com/trainman419/python-cec/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ jfly ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4fd6a3c9376c..87503ea0934a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2996,6 +2996,8 @@ self: super: with self; {
 
   cdxj-indexer = callPackage ../development/python-modules/cdxj-indexer { };
 
+  cec = callPackage ../development/python-modules/cec { };
+
   cel-python = callPackage ../development/python-modules/cel-python { };
 
   celery = callPackage ../development/python-modules/celery { };
