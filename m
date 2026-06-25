From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] python3Packages.pytrec-eval: init at 0.5
Date: Thu, 25 Jun 2026 11:24:33 +0000
Message-ID: <535249.patch.f31870552c3b@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/f31870552c3b93fa0b525c255ecb522f8c2ef7d4
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytrec-eval/default.nix    | 56 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytrec-eval/default.nix

diff --git a/pkgs/development/python-modules/pytrec-eval/default.nix b/pkgs/development/python-modules/pytrec-eval/default.nix
new file mode 100644
index 000000000000..628010cb6b41
--- /dev/null
+++ b/pkgs/development/python-modules/pytrec-eval/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # Build system
+  setuptools,
+  # Dependencies
+  numpy,
+  scipy,
+  # Tests
+  unittestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytrec-eval";
+  version = "0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cvangysel";
+    repo = "pytrec_eval";
+    tag = finalAttrs.version;
+    hash = "sha256-t76D3C5QMJgQMhAg8TGxdtjwaLQhlB8SufAdM3pAZg4=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  # trec_eval which is included in source code requires older C standard
+  env.CFLAGS = "-std=gnu89";
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  # Tests
+  nativeCheckInputs = [ unittestCheckHook ];
+  pythonImportsCheck = [
+    "pytrec_eval"
+  ];
+  unittestFlags = "-s tests -p *test* -v";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pytrec_eval is an Information Retrieval evaluation tool for Python, based on the popular trec_eval";
+    homepage = "https://github.com/cvangysel/pytrec_eval";
+    changelog = "https://github.com/cvangysel/pytrec_eval/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ LodWKobku ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 452c3206f8ed..afc7eef87e27 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -660,6 +660,7 @@ mapAliases {
   pytorch-bin = throw "'pytorch-bin' has been renamed to/replaced by 'torch-bin'"; # Converted to throw 2025-10-29
   pytorchWithCuda = throw "'pytorchWithCuda' has been renamed to/replaced by 'torchWithCuda'"; # Converted to throw 2025-10-29
   pytorchWithoutCuda = throw "'pytorchWithoutCuda' has been renamed to/replaced by 'torchWithoutCuda'"; # Converted to throw 2025-10-29
+  pytrec_eval = throw "'pytrec_eval' has been renamed to/replaced by 'pytrec-eval'"; # added 2026-06-24
   pytwitchapi = throw "'pytwitchapi' has been renamed to/replaced by 'twitchapi'"; # Converted to throw 2025-10-29
   pyupdate = throw "'pyupdate' has been removed because it was unused and unmaintained upstream"; # added 2026-06-11
   pyvicare-neo = throw "'pyvicare-neo' has been renamed to/replaced by 'pyvicare'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f176b25835f6..71bd78fd3bf8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17560,6 +17560,8 @@ self: super: with self; {
 
   pytransportnswv2 = callPackage ../development/python-modules/pytransportnswv2 { };
 
+  pytrec-eval = callPackage ../development/python-modules/pytrec-eval { };
+
   pytricia = callPackage ../development/python-modules/pytricia { };
 
   pytrydan = callPackage ../development/python-modules/pytrydan { };
