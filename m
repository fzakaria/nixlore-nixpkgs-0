From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiosaj: init at 0.2.2
Date: Mon, 23 Nov 2026 18:55:04 +0000
Message-ID: <592214.patch.ff549d8af79f@nixpkgs.nixlore.dev>
In-Reply-To: <592214@nixpkgs.nixlore.dev>
References: <592214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592214/commits/ff549d8af79f309a417bda75640e0e7200cd3c41
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiosaj/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiosaj/default.nix

diff --git a/pkgs/development/python-modules/aiosaj/default.nix b/pkgs/development/python-modules/aiosaj/default.nix
new file mode 100644
index 000000000000..86bf4b6cc530
--- /dev/null
+++ b/pkgs/development/python-modules/aiosaj/default.nix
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
+  pname = "aiosaj";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Rsarrechia";
+    repo = "aiosaj";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9eYaRHepiv2FjgOu5vw0Fth9fVg7EHUPZgvuPuhaCng=";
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
+  pythonImportsCheck = [ "aiosaj" ];
+
+  meta = {
+    description = "Async library to read data from SAJ solar inverters";
+    homepage = "https://github.com/Rsarrechia/aiosaj";
+    changelog = "https://github.com/Rsarrechia/aiosaj/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e6afa846804..02088a19c7fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -556,6 +556,8 @@ self: super: with self; {
 
   aiorwlock = callPackage ../development/python-modules/aiorwlock { };
 
+  aiosaj = callPackage ../development/python-modules/aiosaj { };
+
   aiosendspin = callPackage ../development/python-modules/aiosendspin { };
 
   aiosendspin-mpris = callPackage ../development/python-modules/aiosendspin-mpris { };
