From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.mistralai: init at 1.9.3
Date: Thu, 31 Jul 2025 12:36:40 +0000
Message-ID: <429835.patch.f99d954c466f@nixpkgs.nixlore.dev>
In-Reply-To: <429835@nixpkgs.nixlore.dev>
References: <429835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429835/commits/f99d954c466fa67bdc84d9470ae81e709efc15c3
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mistralai/default.nix      | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/mistralai/default.nix

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
new file mode 100644
index 000000000000..8acb3ad0dab6
--- /dev/null
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+
+  poetry-core,
+
+  eval-type-backport,
+  httpx,
+  pydantic,
+  python-dateutil,
+  typing-inspection,
+
+  authlib,
+  griffe,
+  mcp,
+
+  google-auth,
+  requests,
+
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "mistralai";
+  version = "1.9.3";
+  disabled = pythonOlder "3.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mistralai";
+    repo = "client-python";
+    rev = "v${version}";
+    hash = "sha256-WUmRLaXyfNEVRteZ4Qnbspo331iizOCYZx826qnuscE=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    eval-type-backport
+    httpx
+    pydantic
+    python-dateutil
+    typing-inspection
+  ];
+
+  optional-dependencies = {
+    agents = [
+      authlib
+      griffe
+      mcp
+    ];
+    gcp = [
+      google-auth
+      requests
+    ];
+  };
+
+  # pyproject wants generated README-PYPI.md using speakeasy
+  # but we can just copy existing README.md
+  preBuild = ''
+    cp README.md README-PYPI.md
+  '';
+
+  pythonImportsCheck = [ "mistralai" ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  meta = {
+    description = "Python client library for Mistral AI platform";
+    homepage = "https://github.com/mistralai/client-python";
+    changelog = "https://github.com/mistralai/client-python/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67fafc85c0e4..2506f72098c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9439,6 +9439,8 @@ self: super: with self; {
 
   mistral-common = callPackage ../development/python-modules/mistral-common { };
 
+  mistralai = callPackage ../development/python-modules/mistralai { };
+
   mistune = callPackage ../development/python-modules/mistune { };
 
   mitmproxy = callPackage ../development/python-modules/mitmproxy { };
