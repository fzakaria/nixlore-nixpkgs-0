From: "Simon Shine" <simon@simonshine.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tavily-cli: init at 0.2.1
Date: Mon, 02 Nov 2026 05:42:21 +0000
Message-ID: <582097.patch.bbb047ebe92a@nixpkgs.nixlore.dev>
In-Reply-To: <582097@nixpkgs.nixlore.dev>
References: <582097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582097/commits/bbb047ebe92a91f10b2b38ea6ee936db18129d93
X-GitHub-Login: sshine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tavily-cli/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ta/tavily-cli/package.nix

diff --git a/pkgs/by-name/ta/tavily-cli/package.nix b/pkgs/by-name/ta/tavily-cli/package.nix
new file mode 100644
index 000000000000..061ade98f0d3
--- /dev/null
+++ b/pkgs/by-name/ta/tavily-cli/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tavily-cli";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tavily-ai";
+    repo = "tavily-cli";
+    rev = "a673275091860c8f5b77683cef545a9154da52f5";
+    hash = "sha256-ToaUFis7Ofp1pvT3NK9G0ZeKVj2QmKX+QrTj6Jt8wH0=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    tavily-python
+    click
+    rich
+    httpx
+    packaging
+    requests
+    urllib3
+    certifi
+    psutil
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  # Exercises the upstream curl | sh installer in a stubbed environment that
+  # relies on a full userland (grep, a controlling tty), not the build sandbox.
+  disabledTestPaths = [ "tests/test_install_sh.py" ];
+
+  pythonImportsCheck = [ "tavily_cli" ];
+
+  meta = {
+    description = "CLI and agent tools for the Tavily API";
+    homepage = "https://github.com/tavily-ai/tavily-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sshine ];
+    mainProgram = "tvly";
+  };
+})
