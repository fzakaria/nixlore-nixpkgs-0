From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.attn-gym: init at 0.0.20
Date: Sat, 14 Nov 2026 13:04:09 +0000
Message-ID: <588162.patch.d97c23567b6f@nixpkgs.nixlore.dev>
In-Reply-To: <588162@nixpkgs.nixlore.dev>
References: <588162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588162/commits/d97c23567b6f921d9de88b0d5a54065f0bc282af
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/attn-gym/default.nix       | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/attn-gym/default.nix

diff --git a/pkgs/development/python-modules/attn-gym/default.nix b/pkgs/development/python-modules/attn-gym/default.nix
new file mode 100644
index 000000000000..734663f70d56
--- /dev/null
+++ b/pkgs/development/python-modules/attn-gym/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
+  torch,
+
+  # optional-dependencies
+  apache-tvm-ffi,
+  nvidia-cutlass-dsl,
+  packaging,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "attn-gym";
+  version = "0.0.20";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "meta-pytorch";
+    repo = "attention-gym";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ftytGXYmSf2iPYWw7towfVk8vEJm5W3xVy3vG5oSSV8=";
+  };
+
+  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    torch
+  ];
+
+  optional-dependencies = {
+    linear = [
+      apache-tvm-ffi
+      nvidia-cutlass-dsl
+      packaging
+    ];
+  };
+
+  pythonImportsCheck = [
+    "attn_gym"
+    "attn_gym.linear"
+    "attn_gym.sparse"
+  ];
+
+  # Most tests require a GPU
+  doCheck = false;
+
+  meta = {
+    description = "Helpful tools and examples for working with flex-attention";
+    homepage = "https://github.com/meta-pytorch/attention-gym";
+    changelog = "https://github.com/meta-pytorch/attention-gym/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c0fa85bee09..5670ff52cd41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1575,6 +1575,8 @@ self: super: with self; {
 
   attacut = callPackage ../development/python-modules/attacut { };
 
+  attn-gym = callPackage ../development/python-modules/attn-gym { };
+
   attr = callPackage ../development/python-modules/attr { };
 
   attrdict = callPackage ../development/python-modules/attrdict { };
