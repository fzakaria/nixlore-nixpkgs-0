From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvec-grep: init at 0.2.0
Date: Thu, 03 Sep 2026 08:48:57 +0000
Message-ID: <559437.patch.46a5daa06ada@nixpkgs.nixlore.dev>
In-Reply-To: <559437@nixpkgs.nixlore.dev>
References: <559437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559437/commits/46a5daa06ada8dc0393311c8c8fe28a23554df95
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/zv/zvec-grep/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/zv/zvec-grep/package.nix

diff --git a/pkgs/by-name/zv/zvec-grep/package.nix b/pkgs/by-name/zv/zvec-grep/package.nix
new file mode 100644
index 000000000000..6e06e0c1f8dc
--- /dev/null
+++ b/pkgs/by-name/zv/zvec-grep/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_22,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "zvec-grep";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "zvec-ai";
+    repo = "zvec-grep";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2o/6QWyeZqOy7O8ikO8puqMXmtvWdjS9Y1rNW/SD/Bc=";
+  };
+
+  nodejs = nodejs_22;
+
+  npmDepsHash = "sha256-NPFIAq618jy2wH7ikVg55LWLdPxjcU0OjniwZXPgEhk=";
+
+  # Keep npm rebuild offline; the CPU runtime is bundled and CUDA is optional.
+  env.ONNXRUNTIME_NODE_INSTALL_CUDA = "skip";
+
+  # Node.js already provides the compiler runtime libraries, and the native
+  # addons use $ORIGIN for their bundled shared-library dependencies.
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Local-first hybrid workspace search for humans and AI agents";
+    homepage = "https://github.com/zvec-ai/zvec-grep";
+    changelog = "https://github.com/zvec-ai/zvec-grep/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "zg";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    # @zvec/zvec publishes native bindings for these Linux architectures.
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
