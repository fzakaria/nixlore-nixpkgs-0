From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.fastspec: init at 0.2.3
Date: Sat, 22 Aug 2026 00:14:25 +0000
Message-ID: <555249.patch.33e2b47d4818@nixpkgs.nixlore.dev>
In-Reply-To: <555249@nixpkgs.nixlore.dev>
References: <555249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555249/commits/33e2b47d4818aaa6fbefa3509508dd15bca1a9c4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dynamic OpenAPI and discovery spec client for Python

https://github.com/AnswerDotAI/fastspec
---
 .../python-modules/fastspec/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastspec/default.nix

diff --git a/pkgs/development/python-modules/fastspec/default.nix b/pkgs/development/python-modules/fastspec/default.nix
new file mode 100644
index 000000000000..95d924ea446c
--- /dev/null
+++ b/pkgs/development/python-modules/fastspec/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fastcore,
+  fasttransport,
+  fetchFromGitHub,
+  nix-update-script,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fastspec";
+  version = "0.2.3";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AnswerDotAI";
+    repo = "fastspec";
+    tag = finalAttrs.version;
+    hash = "sha256-bSD3x/oqxfPfUAe5jl5UhXknsvJ39j5voVIX6zDntW4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    fastcore
+    fasttransport
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "fastspec" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dynamic OpenAPI and discovery spec client for Python";
+    homepage = "https://github.com/AnswerDotAI/fastspec";
+    changelog = "https://github.com/AnswerDotAI/fastspec/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f81f44b73208..2d36002dd34f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5945,6 +5945,8 @@ self: super: with self; {
 
   fastrlock = callPackage ../development/python-modules/fastrlock { };
 
+  fastspec = callPackage ../development/python-modules/fastspec { };
+
   fasttext = callPackage ../development/python-modules/fasttext { };
 
   fasttransform = callPackage ../development/python-modules/fasttransform { };
