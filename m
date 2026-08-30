From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiodataloader: init at 0.4.3
Date: Sun, 30 Aug 2026 13:24:49 +0000
Message-ID: <558027.patch.7b5fcfda72cf@nixpkgs.nixlore.dev>
In-Reply-To: <558027@nixpkgs.nixlore.dev>
References: <558027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558027/commits/7b5fcfda72cf0e754d4a30640fda0310cd364b01
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Sonnet 5)
---
 .../python-modules/aiodataloader/default.nix  | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiodataloader/default.nix

diff --git a/pkgs/development/python-modules/aiodataloader/default.nix b/pkgs/development/python-modules/aiodataloader/default.nix
new file mode 100644
index 000000000000..b41bd5c74d66
--- /dev/null
+++ b/pkgs/development/python-modules/aiodataloader/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov,
+  coveralls,
+  mock,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "aiodataloader";
+  version = "0.4.3";
+  pyproject = true;
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "syrusakbary";
+    repo = "aiodataloader";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7UynuXbO0fmcEznaO+0gSx2VcigneZXWOIFaKGklR3s=";
+  };
+
+  dependencies = [ typing-extensions ];
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov
+    coveralls
+    mock
+  ];
+
+  pythonImportCheck = true;
+  meta = {
+    description = "Asyncio DataLoader implementation for Python";
+    homepage = "https://github.com/syrusakbary/aiodataloader";
+    changelog = "https://github.com/syrusakbary/aiodataloader/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mhdask ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28cdeb8e54ac..bbd53c02adad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -278,6 +278,8 @@ self: super: with self; {
 
   aiocurrencylayer = callPackage ../development/python-modules/aiocurrencylayer { };
 
+  aiodataloader = callPackage ../development/python-modules/aiodataloader { };
+
   aiodhcpwatcher = callPackage ../development/python-modules/aiodhcpwatcher { };
 
   aiodiscover = callPackage ../development/python-modules/aiodiscover { };
