From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyheltycloud: init at 0.2.2
Date: Tue, 17 Nov 2026 17:25:32 +0000
Message-ID: <589592.patch.f07ad26c18f0@nixpkgs.nixlore.dev>
In-Reply-To: <589592@nixpkgs.nixlore.dev>
References: <589592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589592/commits/f07ad26c18f0de14655d13d7f680e75cbac6a6d8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyheltycloud/default.nix   | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyheltycloud/default.nix

diff --git a/pkgs/development/python-modules/pyheltycloud/default.nix b/pkgs/development/python-modules/pyheltycloud/default.nix
new file mode 100644
index 000000000000..a05702a7f5e4
--- /dev/null
+++ b/pkgs/development/python-modules/pyheltycloud/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyheltycloud";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ebaschiera";
+    repo = "pyheltycloud";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jSDppVQ4biJfwrYTuFDHPskhIYUC3hdzB6Ya0GGdVA8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ aiohttp ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyheltycloud" ];
+
+  meta = {
+    description = "Async client for the Helty cloud (hcloud) of Helty Flow VMC units";
+    homepage = "https://github.com/ebaschiera/pyheltycloud";
+    changelog = "https://github.com/ebaschiera/pyheltycloud/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2d398202ea5..196ca1c59878 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15414,6 +15414,8 @@ self: super: with self; {
 
   pyhelty = callPackage ../development/python-modules/pyhelty { };
 
+  pyheltycloud = callPackage ../development/python-modules/pyheltycloud { };
+
   pyheos = callPackage ../development/python-modules/pyheos { };
 
   pyhepmc = callPackage ../development/python-modules/pyhepmc { };
