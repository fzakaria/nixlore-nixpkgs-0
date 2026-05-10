From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyomie: init at 1.1.1
Date: Sun, 10 May 2026 05:05:12 +0000
Message-ID: <518578.patch.acd96e1a0e5f@nixpkgs.nixlore.dev>
In-Reply-To: <518578@nixpkgs.nixlore.dev>
References: <518578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518578/commits/acd96e1a0e5f1f0c13fd0d02bb1031adf85ff258
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyomie/default.nix         | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyomie/default.nix

diff --git a/pkgs/development/python-modules/pyomie/default.nix b/pkgs/development/python-modules/pyomie/default.nix
new file mode 100644
index 000000000000..3709034e38d2
--- /dev/null
+++ b/pkgs/development/python-modules/pyomie/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  aiohttp,
+  aioresponses,
+  buildPythonPackage,
+  deepdiff,
+  fetchFromGitHub,
+  poetry-core,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  rich,
+  typer,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyomie";
+  version = "1.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "luuuis";
+    repo = "pyomie";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BOaOClTXeoRxWb2aJKN6+lQRCLAShvHPXsUZBbH0mno=";
+  };
+
+  build-system = [ poetry-core ];
+
+  pythonRelaxDeps = [ "typer" ];
+
+  dependencies = [
+    aiohttp
+    rich
+    typer
+  ];
+
+  nativeCheckInputs = [
+    aioresponses
+    deepdiff
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyomie" ];
+
+  meta = {
+    description = "Client for OMIE - Spain and Portugal electricity market data";
+    homepage = "https://github.com/luuuis/pyomie";
+    changelog = "https://github.com/luuuis/pyomie/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6764c6b7795e..6ca1ace8aa72 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14576,6 +14576,8 @@ self: super: with self; {
 
   pyombi = callPackage ../development/python-modules/pyombi { };
 
+  pyomie = callPackage ../development/python-modules/pyomie { };
+
   pyomo = callPackage ../development/python-modules/pyomo { };
 
   pyopen-wakeword = callPackage ../development/python-modules/pyopen-wakeword/default.nix { };
