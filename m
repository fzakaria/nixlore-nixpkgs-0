From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.multi-demangle: init at 2.1.1
Date: Sun, 08 Nov 2026 11:30:10 +0000
Message-ID: <584909.patch.d458178977aa@nixpkgs.nixlore.dev>
In-Reply-To: <584909@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909/commits/d458178977aaa7992d95d69419349cd10d0c018a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: nix-init
---
 .../python-modules/multi-demangle/default.nix | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/multi-demangle/default.nix

diff --git a/pkgs/development/python-modules/multi-demangle/default.nix b/pkgs/development/python-modules/multi-demangle/default.nix
new file mode 100644
index 000000000000..c5699e50a527
--- /dev/null
+++ b/pkgs/development/python-modules/multi-demangle/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cargo,
+  rustPlatform,
+  rustc,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "multi-demangle";
+  version = "2.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AppThreat";
+    repo = "multi-demangle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zzTgBfOR+GblrRNmTKgFMcY/rT4Dds5aszXblEhc428=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-YTNsnrb6ev9mWE8WcSRZa1337ex2hjzm4QkJPdV3NPQ=";
+  };
+
+  build-system = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  pythonImportsCheck = [
+    "multi_demangle"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Demangling support for various languages and compilers";
+    homepage = "https://github.com/AppThreat/multi-demangle";
+    changelog = "https://github.com/AppThreat/multi-demangle/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 089fa93733c5..23467bb54d8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11467,6 +11467,8 @@ self: super: with self; {
 
   mulpyplexer = callPackage ../development/python-modules/mulpyplexer { };
 
+  multi-demangle = callPackage ../development/python-modules/multi-demangle { };
+
   multi-key-dict = callPackage ../development/python-modules/multi-key-dict { };
 
   multiaddr = callPackage ../development/python-modules/multiaddr { };
