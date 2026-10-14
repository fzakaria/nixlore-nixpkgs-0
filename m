From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyzonneplan: init at 0.2.0
Date: Wed, 14 Oct 2026 03:54:37 +0000
Message-ID: <573873.patch.dbd644c9b5c8@nixpkgs.nixlore.dev>
In-Reply-To: <573873@nixpkgs.nixlore.dev>
References: <573873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573873/commits/dbd644c9b5c8174ecea3692d36585d98e7384a76
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyzonneplan/default.nix    | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyzonneplan/default.nix

diff --git a/pkgs/development/python-modules/pyzonneplan/default.nix b/pkgs/development/python-modules/pyzonneplan/default.nix
new file mode 100644
index 000000000000..906a4b1cd810
--- /dev/null
+++ b/pkgs/development/python-modules/pyzonneplan/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  aiohttp,
+  aresponses,
+  buildPythonPackage,
+  fetchFromGitHub,
+  freezegun,
+  hatchling,
+  mashumaro,
+  orjson,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  syrupy,
+  tenacity,
+  yarl,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyzonneplan";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "erwindouna";
+    repo = "pyzonneplan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uvNp/yP6k+qLlBXQmh0gM4kbFS8uAZfyonMGCvxbn38=";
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
+    freezegun
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+    syrupy
+  ];
+
+  pythonImportsCheck = [ "pyzonneplan" ];
+
+  meta = {
+    description = "Asynchronous Python client for the Zonneplan API";
+    homepage = "https://github.com/erwindouna/pyzonneplan";
+    changelog = "https://github.com/erwindouna/pyzonneplan/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 96c82a2753e8..643ff4de67fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17679,6 +17679,8 @@ self: super: with self; {
 
   pyzmq = callPackage ../development/python-modules/pyzmq { };
 
+  pyzonneplan = callPackage ../development/python-modules/pyzonneplan { };
+
   pyzotero = callPackage ../development/python-modules/pyzotero { };
 
   pyzstd = callPackage ../development/python-modules/pyzstd { zstd-c = pkgs.zstd; };
