From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.drain3: init at 0.9.11
Date: Sat, 14 Nov 2026 23:19:42 +0000
Message-ID: <588393.patch.bda327984e1b@nixpkgs.nixlore.dev>
In-Reply-To: <588393@nixpkgs.nixlore.dev>
References: <588393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588393/commits/bda327984e1b85cdb567f99564a5aca7d5939aff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Robust streaming log template miner based on the Drain algorithm

https://github.com/logpai/Drain3
---
 .../python-modules/drain3/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/drain3/default.nix

diff --git a/pkgs/development/python-modules/drain3/default.nix b/pkgs/development/python-modules/drain3/default.nix
new file mode 100644
index 000000000000..4fab2ec9a696
--- /dev/null
+++ b/pkgs/development/python-modules/drain3/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  cachetools,
+  fetchFromGitHub,
+  jsonpickle,
+  kafka-python,
+  nix-update-script,
+  pytestCheckHook,
+  redis,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "drain3";
+  version = "0.9.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "logpai";
+    repo = "Drain3";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WLsBoCAW7g4Ofoo88u3wncb9AtohKwLzGR50sVVKd/M=";
+  };
+
+  pythonRelaxDeps = [
+    "cachetools"
+    "jsonpickle"
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cachetools
+    jsonpickle
+    kafka-python
+    redis
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "drain3" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Robust streaming log template miner based on the Drain algorithm";
+    homepage = "https://github.com/logpai/Drain3";
+    changelog = "https://github.com/logpai/Drain3/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62029174486c..156522047b6d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5270,6 +5270,8 @@ self: super: with self; {
 
   dragonmapper = callPackage ../development/python-modules/dragonmapper { };
 
+  drain3 = callPackage ../development/python-modules/drain3 { };
+
   dramatiq = callPackage ../development/python-modules/dramatiq { };
 
   dramatiq-abort = callPackage ../development/python-modules/dramatiq-abort { };
