From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioseafile: init at 0.1.3
Date: Mon, 23 Nov 2026 19:22:08 +0000
Message-ID: <592228.patch.e75752f28242@nixpkgs.nixlore.dev>
In-Reply-To: <592228@nixpkgs.nixlore.dev>
References: <592228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592228/commits/e75752f28242c22c7649bdab69157cc8040f0cbc
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aioseafile/default.nix     | 70 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioseafile/default.nix

diff --git a/pkgs/development/python-modules/aioseafile/default.nix b/pkgs/development/python-modules/aioseafile/default.nix
new file mode 100644
index 000000000000..e633bb540de0
--- /dev/null
+++ b/pkgs/development/python-modules/aioseafile/default.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  aiohttp,
+  aresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  mashumaro,
+  orjson,
+  pyprojectVersionPatchHook,
+  pytest-asyncio_0,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pythonOlder,
+  syrupy,
+  tenacity,
+  yarl,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aioseafile";
+  version = "0.1.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.14";
+
+  src = fetchFromGitHub {
+    owner = "erwindouna";
+    repo = "aioseafile";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fFeaiGFYlU4bQ5rgRgttAgjWsgS1EXxyrLhnLnBQ7eQ=";
+  };
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+    orjson
+    tenacity
+    yarl
+  ];
+
+  nativeCheckInputs = [
+    aresponses
+    pytest-asyncio_0
+    pytest-cov-stub
+    pytestCheckHook
+    syrupy
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  # aresponses uses pytest-asyncio 0.x, which evaluates type-only imports during collection.
+  preCheck = ''
+    sed -i '1i from __future__ import annotations' tests/conftest.py tests/test_*.py
+  '';
+
+  pythonImportsCheck = [ "aioseafile" ];
+
+  meta = {
+    description = "Asynchronous Python client for the Seafile Web API";
+    homepage = "https://github.com/erwindouna/aioseafile";
+    changelog = "https://github.com/erwindouna/aioseafile/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694a431febfc..4c7fd41c474e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -558,6 +558,8 @@ self: super: with self; {
 
   aiosaj = callPackage ../development/python-modules/aiosaj { };
 
+  aioseafile = callPackage ../development/python-modules/aioseafile { };
+
   aiosendspin = callPackage ../development/python-modules/aiosendspin { };
 
   aiosendspin-mpris = callPackage ../development/python-modules/aiosendspin-mpris { };
