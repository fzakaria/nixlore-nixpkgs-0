From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cachetools-async: init at 0.0.5
Date: Sun, 30 Aug 2026 14:02:34 +0000
Message-ID: <558047.patch.0142e61fa878@nixpkgs.nixlore.dev>
In-Reply-To: <558047@nixpkgs.nixlore.dev>
References: <558047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558047/commits/0142e61fa8789b8d9c6d429177dc367bd3022ddf
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Sonnet 5)
---
 .../cachetools-async/default.nix              | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/cachetools-async/default.nix

diff --git a/pkgs/development/python-modules/cachetools-async/default.nix b/pkgs/development/python-modules/cachetools-async/default.nix
new file mode 100644
index 000000000000..8752e5d14348
--- /dev/null
+++ b/pkgs/development/python-modules/cachetools-async/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+  cachetools,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "cachetools-async";
+  version = "0.0.5";
+  pyproject = true;
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "imnotjames";
+    repo = "cachetools-async";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mZrgVE9ctGdXIjBfazbg2kYwP0gV/j4qDfel4Oarldg=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ cachetools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov
+  ];
+
+  pythonImportCheck = true;
+  meta = {
+    description = "Decorators for caching asyncio functions and methods, inspired by cachetools";
+    homepage = "https://github.com/imnotjames/cachetools-async";
+    changelog = "https://github.com/imnotjames/cachetools-async/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mhdask ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28cdeb8e54ac..007584e54e66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2790,6 +2790,8 @@ self: super: with self; {
 
   cachetools = callPackage ../development/python-modules/cachetools { };
 
+  cachetools-async = callPackage ../development/python-modules/cachetools-async { };
+
   cachey = callPackage ../development/python-modules/cachey { };
 
   cachier = callPackage ../development/python-modules/cachier { };
