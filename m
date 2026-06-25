From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] python3Packages.qq-botpy: init at 1.2.1
Date: Thu, 25 Jun 2026 11:24:39 +0000
Message-ID: <535249.patch.d94c1b00cab4@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/d94c1b00cab48dbd0c16f2f88d78ee0902af7017
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qq-botpy/default.nix       | 69 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/qq-botpy/default.nix

diff --git a/pkgs/development/python-modules/qq-botpy/default.nix b/pkgs/development/python-modules/qq-botpy/default.nix
new file mode 100644
index 000000000000..421dfae41329
--- /dev/null
+++ b/pkgs/development/python-modules/qq-botpy/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # Build system
+  setuptools,
+  # Dependencies
+  aiohttp,
+  apscheduler,
+  pre-commit,
+  pyyaml,
+  # Tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "qq-botpy";
+  version = "1.2.1";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "tencent-connect";
+    repo = "botpy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+wc8yY/wY1Vlar+GH4U2Tjmb6sO5XdRJLERrsICJ4jc=";
+  };
+
+  # setup.py reads version from an env variable
+  env.VERSION_NAME = finalAttrs.version;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+    apscheduler
+    pre-commit
+    pyyaml
+  ];
+
+  preCheck = ''
+    # Fix wrong test filename
+    cp tests/".test(demo).yaml" tests/.test.yaml
+  '';
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [
+    "botpy"
+  ];
+  enabledTestPaths = [
+    "tests/"
+  ];
+  disabledTestPaths = [
+    # Requires connection to QQ servers
+    "tests/test_api.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Python SDK for QQ channel bot";
+    homepage = "https://github.com/tencent-connect/botpy";
+    changelog = "https://github.com/tencent-connect/botpy/releases/tag/v${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ LodWKobku ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8111ec80fa87..7d453a429dab 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -145,6 +145,7 @@ mapAliases {
   blockchain = throw "'blockchain' has been removed because its source is unavailable"; # added 2026-07-20
   bloodhound-py = bloodhound; # added 2026-08-04
   boiboite-opener-framework = throw "'boiboite-opener-framework' has been removed as it was unmaintained upstream"; # Added 2026-03-23
+  botpy = "'botpy' has been renamed to/replaced by 'qq-botpy'"; # added 2026-06-25
   brother-ql = brother-ql-next; # Added 2026-08-08
   bsblan = throw "'bsblan' has been renamed to/replaced by 'python-bsblan'"; # Converted to throw 2025-10-29
   bsddb3 = throw "'bsddb3' has been removed because it was deprecated in favor of 'berkeleydb'"; # added 2026-01-20
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd67429d25a4..4b5051689840 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17844,6 +17844,8 @@ self: super: with self; {
 
   qpsolvers = callPackage ../development/python-modules/qpsolvers { };
 
+  qq-botpy = callPackage ../development/python-modules/qq-botpy { };
+
   qrcode = callPackage ../development/python-modules/qrcode { };
 
   qrcode-terminal = callPackage ../development/python-modules/qrcode-terminal { };
