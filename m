From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fast-depends: init at 3.0.7
Date: Sun, 30 Aug 2026 14:06:31 +0000
Message-ID: <558048.patch.91d0c3c67c12@nixpkgs.nixlore.dev>
In-Reply-To: <558048@nixpkgs.nixlore.dev>
References: <558048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558048/commits/91d0c3c67c126f3b283b70c4699e10117f40b4cb
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Sonnet 5)
---
 .../python-modules/fast-depends/default.nix   | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/fast-depends/default.nix

diff --git a/pkgs/development/python-modules/fast-depends/default.nix b/pkgs/development/python-modules/fast-depends/default.nix
new file mode 100644
index 000000000000..d79409dc722f
--- /dev/null
+++ b/pkgs/development/python-modules/fast-depends/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  uv-build,
+  anyio,
+  typing-extensions,
+  pydantic,
+  pytestCheckHook,
+  dirty-equals,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "fast-depends";
+  version = "3.0.7";
+  pyproject = true;
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "Lancetnik";
+    repo = "FastDepends";
+    tag = finalAttrs.version;
+    hash = "sha256-AjQS7aqz0/CojwHlyD6ZU575SdhxGcaA6unE62gzxnE=";
+  };
+
+  dependencies = [
+    anyio
+    typing-extensions
+  ];
+
+  build-system = [ uv-build ];
+
+  optional-dependencies = {
+    pydantic = [ pydantic ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    dirty-equals
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.pydantic;
+
+  pythonImportsCheck = [ "fast_depends" ];
+
+  meta = {
+    description = "Dependency injection system extracted from FastAPI, with async and sync support";
+    homepage = "https://github.com/Lancetnik/FastDepends";
+    changelog = "https://github.com/Lancetnik/FastDepends/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mhdask ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28cdeb8e54ac..50a87c278dc2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5872,6 +5872,8 @@ self: super: with self; {
 
   fast-colorthief = callPackage ../development/python-modules/fast-colorthief { };
 
+  fast-depends = callPackage ../development/python-modules/fast-depends { };
+
   fast-histogram = callPackage ../development/python-modules/fast-histogram { };
 
   fast-query-parsers = callPackage ../development/python-modules/fast-query-parsers { };
