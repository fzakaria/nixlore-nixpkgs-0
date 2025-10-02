From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.sigstore-models: init at 0.0.5
Date: Thu, 02 Oct 2025 07:34:48 +0000
Message-ID: <447934.patch.c821dc3bc6ab@nixpkgs.nixlore.dev>
In-Reply-To: <447934@nixpkgs.nixlore.dev>
References: <447934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447934/commits/c821dc3bc6ab812b2d0fd1745cb4ba7282ad1b6f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pydantic-based, protobuf-free data models for Sigstore

https://github.com/astral-sh/sigstore-models
---
 .../sigstore-models/default.nix               | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/sigstore-models/default.nix

diff --git a/pkgs/development/python-modules/sigstore-models/default.nix b/pkgs/development/python-modules/sigstore-models/default.nix
new file mode 100644
index 000000000000..2a45c9cdef5a
--- /dev/null
+++ b/pkgs/development/python-modules/sigstore-models/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pydantic,
+  typing-extensions,
+  uv-build,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "sigstore-models";
+  version = "0.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "astral-sh";
+    repo = "sigstore-models";
+    tag = "v${version}";
+    hash = "sha256-zlIZzfgHZPEuiZu3JNX74Cg1jPNaO1HUhMtpxoyOoqk=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    pydantic
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "sigstore_models" ];
+
+  meta = {
+    description = "Pydantic-based, protobuf-free data models for Sigstore";
+    homepage = "https://github.com/astral-sh/sigstore-models";
+    changelog = "https://github.com/astral-sh/sigstore-models/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb45c286334a..23911cd68d0f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16753,6 +16753,8 @@ self: super: with self; {
 
   sigstore = callPackage ../development/python-modules/sigstore { };
 
+  sigstore-models = callPackage ../development/python-modules/sigstore-models { };
+
   sigstore-protobuf-specs = callPackage ../development/python-modules/sigstore-protobuf-specs { };
 
   sigstore-rekor-types = callPackage ../development/python-modules/sigstore-rekor-types { };
