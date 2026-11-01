From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-terminal: init at 0.14.8
Date: Sun, 01 Nov 2026 14:19:39 +0000
Message-ID: <581776.patch.0a0df9e8a17c@nixpkgs.nixlore.dev>
In-Reply-To: <581776@nixpkgs.nixlore.dev>
References: <581776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581776/commits/0a0df9e8a17ca0f7671dc8bbca381f2e97f1afdb
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-terminal/package.nix | 65 +++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/op/open-terminal/package.nix

diff --git a/pkgs/by-name/op/open-terminal/package.nix b/pkgs/by-name/op/open-terminal/package.nix
new file mode 100644
index 000000000000..4464abb651be
--- /dev/null
+++ b/pkgs/by-name/op/open-terminal/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "open-terminal";
+  version = "0.14.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "open-webui";
+    repo = "open-terminal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6fnHCIdEJ3O7utV6limxAK5Dmsx0G/hjCyL2kCXz/jU=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies =
+    with python3Packages;
+    [
+      aiofiles
+      click
+      fastapi
+      httpx
+      ipykernel
+      nbclient
+      openpyxl
+      pypdf
+      python-docx
+      python-multipart
+      python-pptx
+      striprtf
+      uvicorn
+      xlrd
+    ]
+    ++ uvicorn.optional-dependencies.standard;
+
+  # No python tests nor --version flag
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "open_terminal"
+    "open_terminal.cli"
+    "open_terminal.utils.notebooks"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Self-hosted remote terminal API for AI agents, used by Open WebUI";
+    homepage = "https://github.com/open-webui/open-terminal";
+    changelog = "https://github.com/open-webui/open-terminal/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      liberodark
+      julm
+    ];
+    mainProgram = "open-terminal";
+    platforms = lib.platforms.linux;
+  };
+})
