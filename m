From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.idrive-e2-client: init at 0.1.1
Date: Sun, 22 Mar 2026 21:22:35 +0000
Message-ID: <502312.patch.e68989bc5e10@nixpkgs.nixlore.dev>
In-Reply-To: <502312@nixpkgs.nixlore.dev>
References: <502312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502312/commits/e68989bc5e10d7709b552b7ae6eb119fdb642622
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../idrive-e2-client/default.nix              | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/idrive-e2-client/default.nix

diff --git a/pkgs/development/python-modules/idrive-e2-client/default.nix b/pkgs/development/python-modules/idrive-e2-client/default.nix
new file mode 100644
index 000000000000..da5b25f4cc27
--- /dev/null
+++ b/pkgs/development/python-modules/idrive-e2-client/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  aiohttp,
+  typing-extensions,
+
+  # tests
+  aioresponses,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "idrive-e2-client";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "patrickvorgers";
+    repo = "idrive-e2-client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-T/tPFcwowZuAoAdJayWvWoir13U+dOTGxjFfsgrOJCo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "idrive_e2" ];
+
+  meta = {
+    description = "Asynchronous client for IDrive e2";
+    homepage = "https://github.com/patrickvorgers/idrive-e2-client";
+    changelog = "https://github.com/patrickvorgers/idrive-e2-client/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7441c4aa8e3f..f997af8f7b2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7370,6 +7370,8 @@ self: super: with self; {
 
   idna-ssl = callPackage ../development/python-modules/idna-ssl { };
 
+  idrive-e2-client = callPackage ../development/python-modules/idrive-e2-client { };
+
   idstools = callPackage ../development/python-modules/idstools { };
 
   ifaddr = callPackage ../development/python-modules/ifaddr { };
