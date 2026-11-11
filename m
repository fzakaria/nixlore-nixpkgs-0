From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] python3Packages.llm-cmd-comp: init at 1.2.0
Date: Wed, 11 Nov 2026 00:14:18 +0000
Message-ID: <586490.patch.6a51d72a96ca@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/6a51d72a96cab91ed3e0e9e2e9f8be09e0bf45a5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llm-cmd-comp/default.nix   | 44 +++++++++++++++++++
 .../python-modules/llm/default.nix            |  1 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/llm-cmd-comp/default.nix

diff --git a/pkgs/development/python-modules/llm-cmd-comp/default.nix b/pkgs/development/python-modules/llm-cmd-comp/default.nix
new file mode 100644
index 000000000000..69e9cd4402bf
--- /dev/null
+++ b/pkgs/development/python-modules/llm-cmd-comp/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  llm-cmd-comp,
+  prompt-toolkit,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "llm-cmd-comp";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CGamesPlay";
+    repo = "llm-cmd-comp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0wUM8mJdGB/Y6xs1bYd0VauI8KoTYgbODgJRtCu51XM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    llm
+    prompt-toolkit
+  ];
+
+  # No Python tests upstream, only a shell-driven integration test.
+  doCheck = false;
+
+  pythonImportsCheck = [ "llm_cmd_comp" ];
+
+  passthru.tests = llm.mkPluginTest llm-cmd-comp;
+
+  meta = {
+    description = "Use LLM to generate commands for your shell";
+    homepage = "https://github.com/CGamesPlay/llm-cmd-comp";
+    changelog = "https://github.com/CGamesPlay/llm-cmd-comp/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+})
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index 7d8a4292380e..b4268f99467f 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -66,6 +66,7 @@ let
       llm-all-models-async ? false,
       llm-anthropic ? false,
       llm-cmd ? false,
+      llm-cmd-comp ? false,
       llm-command-r ? false,
       llm-deepseek ? false,
       llm-docs ? false,
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60d0c983ce12..a04dc5fa3897 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10226,6 +10226,8 @@ self: super: with self; {
 
   llm-cmd = callPackage ../development/python-modules/llm-cmd { };
 
+  llm-cmd-comp = callPackage ../development/python-modules/llm-cmd-comp { };
+
   llm-command-r = callPackage ../development/python-modules/llm-command-r { };
 
   llm-deepseek = callPackage ../development/python-modules/llm-deepseek { };
