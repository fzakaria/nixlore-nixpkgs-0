From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.fasttransport: init at 0.0.1
Date: Sat, 22 Aug 2026 00:14:24 +0000
Message-ID: <555249.patch.924f3f5f2b8f@nixpkgs.nixlore.dev>
In-Reply-To: <555249@nixpkgs.nixlore.dev>
References: <555249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555249/commits/924f3f5f2b8f89fd96464fb1c69250a19089555a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sync and async HTTP transports over httpx2, plus base classes for
small REST clients

https://github.com/AnswerDotAI/fasttransport
---
 .../python-modules/fasttransport/default.nix  | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/fasttransport/default.nix

diff --git a/pkgs/development/python-modules/fasttransport/default.nix b/pkgs/development/python-modules/fasttransport/default.nix
new file mode 100644
index 000000000000..a809f4988133
--- /dev/null
+++ b/pkgs/development/python-modules/fasttransport/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  fastcore,
+  httpx2,
+  cachy,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fasttransport";
+  version = "0.0.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "fasttransport";
+    tag = finalAttrs.version;
+    hash = "sha256-A/24Q/xf92eQan/cKWbgCAMyO3J5WXKpNYdTJhESK5Q=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    fastcore
+    httpx2
+  ];
+
+  optional-dependencies = {
+    dev = [ cachy ];
+  };
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "fasttransport" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Sync and async HTTP transports over httpx2, plus base classes for small REST clients";
+    homepage = "https://github.com/AnswerDotAI/fasttransport";
+    changelog = "https://github.com/AnswerDotAI/fasttransport/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26bfbf8c9e9e..f81f44b73208 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5949,6 +5949,8 @@ self: super: with self; {
 
   fasttransform = callPackage ../development/python-modules/fasttransform { };
 
+  fasttransport = callPackage ../development/python-modules/fasttransport { };
+
   fastuuid = callPackage ../development/python-modules/fastuuid { };
 
   faust-cchardet = callPackage ../development/python-modules/faust-cchardet { };
