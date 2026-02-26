From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.yardstick: init at 0.16.1
Date: Thu, 26 Feb 2026 08:53:55 +0000
Message-ID: <494293.patch.29d9bb2ce045@nixpkgs.nixlore.dev>
In-Reply-To: <494293@nixpkgs.nixlore.dev>
References: <494293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494293/commits/29d9bb2ce045f0a0eaa4318286fe3e76737177e8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to compare vulnerability scanners results

https://github.com/anchore/yardstick
---
 .../python-modules/yardstick/default.nix      | 77 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/development/python-modules/yardstick/default.nix

diff --git a/pkgs/development/python-modules/yardstick/default.nix b/pkgs/development/python-modules/yardstick/default.nix
new file mode 100644
index 000000000000..315df02cd4e4
--- /dev/null
+++ b/pkgs/development/python-modules/yardstick/default.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  click,
+  dataclass-wizard,
+  dataclasses-json,
+  fetchFromGitHub,
+  gitpython,
+  hatchling,
+  importlib-metadata,
+  mergedeep,
+  omitempty,
+  prompt-toolkit,
+  pygments,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-mock,
+  pytestCheckHook,
+  pyyaml,
+  requests,
+  tabulate,
+  uv-dynamic-versioning,
+  xxhash,
+  zstandard,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "yardstick";
+  version = "0.16.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "anchore";
+    repo = "yardstick";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4Kwgm2gmgOam7AVzlGYT3QhAyJf14h3pZohrhbzprpg=";
+  };
+
+  build-system = [
+    hatchling
+    uv-dynamic-versioning
+  ];
+
+  dependencies = [
+    click
+    dataclass-wizard
+    dataclasses-json
+    gitpython
+    importlib-metadata
+    mergedeep
+    omitempty
+    prompt-toolkit
+    pygments
+    pyyaml
+    requests
+    tabulate
+    xxhash
+    zstandard
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "yardstick" ];
+
+  meta = {
+    description = "Module to compare vulnerability scanners results";
+    homepage = "https://github.com/anchore/yardstick";
+    changelog = "https://github.com/anchore/yardstick/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1fcea480028..648410cc92be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21175,6 +21175,8 @@ self: super: with self; {
 
   yaramod = callPackage ../development/python-modules/yaramod { };
 
+  yardstick = callPackage ../development/python-modules/yardstick { };
+
   yarg = callPackage ../development/python-modules/yarg { };
 
   yargy = callPackage ../development/python-modules/yargy { };
