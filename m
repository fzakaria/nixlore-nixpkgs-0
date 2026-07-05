From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnsapi: init at 0-unstable-2026-07-06
Date: Sun, 05 Jul 2026 07:55:13 +0000
Message-ID: <538597.patch.c6e32bcabfe0@nixpkgs.nixlore.dev>
In-Reply-To: <538597@nixpkgs.nixlore.dev>
References: <538597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538597/commits/c6e32bcabfe0018100708f9b94d90bb537f76b98
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnsapi/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/rn/rnsapi/package.nix

diff --git a/pkgs/by-name/rn/rnsapi/package.nix b/pkgs/by-name/rn/rnsapi/package.nix
new file mode 100644
index 000000000000..4d1543986eb3
--- /dev/null
+++ b/pkgs/by-name/rn/rnsapi/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "rnsapi";
+  version = "0-unstable-2026-07-06";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "attermann";
+    repo = "ReticulumAPI";
+    rev = "9dc2a562c7e8695fb08c5204a403052a19af03d2";
+    hash = "sha256-8WsQyJtxkXVaObBHQCQ2VrqJUApSyePL1IVUoTE4XPk=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    cryptography
+    rns
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-aiohttp
+    pytest-asyncio
+    pytest-timeout
+  ];
+
+  pythonImportsCheck = [
+    "rnsapi"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "REST + WebSocket API daemon that exposes the full Reticulum Network Stack (RNS) service over HTTP(S) and WS(S)";
+    homepage = "https://github.com/attermann/ReticulumAPI";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "reticulum-api";
+  };
+})
