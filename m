From: "Seth Henderson" <ivanhen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.markovify: init at 0.9.4
Date: Sun, 27 Sep 2026 15:16:13 +0000
Message-ID: <567534.patch.4a8fee2a21e5@nixpkgs.nixlore.dev>
In-Reply-To: <567534@nixpkgs.nixlore.dev>
References: <567534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567534/commits/4a8fee2a21e5d27c974306203c0a43b5ec318603
X-GitHub-Login: MCT32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/markovify/default.nix      | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/markovify/default.nix

diff --git a/pkgs/development/python-modules/markovify/default.nix b/pkgs/development/python-modules/markovify/default.nix
new file mode 100644
index 000000000000..9f2f3c13eea0
--- /dev/null
+++ b/pkgs/development/python-modules/markovify/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  setuptools,
+  unidecode,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "markovify";
+  version = "0.9.4";
+
+  src = fetchFromGitHub {
+    owner = "jsvine";
+    repo = "markovify";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FXsEdazx72K/ZC/14bN0SgeL+eTvuEZKfPe9lBOFSuI=";
+  };
+
+  # specific to buildPythonPackage, see its reference
+  pyproject = true;
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "markovify" ];
+
+  dependencies = [
+    unidecode
+  ];
+
+  meta = {
+    description = "Extensible Markov chain generator";
+    homepage = "https://github.com/jsvine/markovify";
+    changelog = "https://github.com/jsvine/markovify/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      MCT32
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9dc9d2c5a853..5b668ac89c61 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10533,6 +10533,8 @@ self: super: with self; {
 
   marko = callPackage ../development/python-modules/marko { };
 
+  markovify = callPackage ../development/python-modules/markovify { };
+
   markuppy = callPackage ../development/python-modules/markuppy { };
 
   markups = callPackage ../development/python-modules/markups { };
