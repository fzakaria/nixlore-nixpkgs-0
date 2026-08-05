From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openhack: init at 0.2.1
Date: Wed, 05 Aug 2026 20:42:19 +0000
Message-ID: <549666.patch.eac95040cd79@nixpkgs.nixlore.dev>
In-Reply-To: <549666@nixpkgs.nixlore.dev>
References: <549666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549666/commits/eac95040cd791f1360cee43857a9a914a861dc36
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open Source Agentic Security Scanner

https://github.com/openhackai/openhack
---
 pkgs/by-name/op/openhack/package.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/op/openhack/package.nix

diff --git a/pkgs/by-name/op/openhack/package.nix b/pkgs/by-name/op/openhack/package.nix
new file mode 100644
index 000000000000..e36e3a9d9458
--- /dev/null
+++ b/pkgs/by-name/op/openhack/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "openhack";
+  version = "0.2.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "openhackai";
+    repo = "openhack";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GY95oijrD/yTZI8DpbRVkCXRhMIw5Zsukt22tnglCVc=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    aiohttp
+    httpx
+    openai
+    playwright
+    prompt-toolkit
+    pydantic
+    pydantic-settings
+    pygments
+    rich
+    tree-sitter
+    tree-sitter-javascript
+    tree-sitter-python
+    tree-sitter-typescript
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  pythonImportsCheck = [ "openhack" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Open Source Agentic Security Scanner";
+    homepage = "https://github.com/openhackai/openhack";
+    changelog = "https://github.com/openhackai/openhack/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "openhack";
+  };
+})
