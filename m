From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp-bin: init at 18.1.10
Date: Sat, 11 Jul 2026 21:15:34 +0000
Message-ID: <540856.patch.f3b2b1e3a035@nixpkgs.nixlore.dev>
In-Reply-To: <540856@nixpkgs.nixlore.dev>
References: <540856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540856/commits/f3b2b1e3a035e1b98c8ecfa542dc82add884d672
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh-my-pi (omp) is an AI coding agent for the terminal with hash-anchored
edits, LSP integration, DAP debugging, subagents, browser automation, and
support for 40+ LLM providers. It is a fork of Pi by Mario Zechner,
rewritten with a Rust core (~55k lines) for in-process search, shell, AST,
and syntax highlighting.

This packages the pre-built standalone binaries from GitHub releases,
which embed the Bun runtime, the TypeScript agent, and the Rust N-API
native addon into a single executable.

Homepage: https://omp.sh
Changelog: https://github.com/can1357/oh-my-pi/releases
Assisted-by: Z.Ai/GLM
---
 pkgs/by-name/om/omp-bin/package.nix | 91 +++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/om/omp-bin/package.nix

diff --git a/pkgs/by-name/om/omp-bin/package.nix b/pkgs/by-name/om/omp-bin/package.nix
new file mode 100644
index 000000000000..55e7f405a869
--- /dev/null
+++ b/pkgs/by-name/om/omp-bin/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "omp-bin";
+  version = "18.1.10";
+
+  src =
+    let
+      sources = {
+        x86_64-linux = {
+          url = "https://github.com/can1357/oh-my-pi/releases/download/v${finalAttrs.version}/omp-linux-x64";
+          hash = "sha256-6R1VmO5H4dQJn9hobcn2HJt1Xy6gd9Xxd0q6EHIyH54=";
+        };
+        aarch64-linux = {
+          url = "https://github.com/can1357/oh-my-pi/releases/download/v${finalAttrs.version}/omp-linux-arm64";
+          hash = "sha256-s/Kzm7FWWeVaNAhxokQWNZCIAlF55MIOfKHCPlMNY20=";
+        };
+        x86_64-darwin = {
+          url = "https://github.com/can1357/oh-my-pi/releases/download/v${finalAttrs.version}/omp-darwin-x64";
+          hash = "sha256-87MB+qpAOKus/ALAH/Y+hnieV3v37sIBuSExUCg1s/U=";
+        };
+        aarch64-darwin = {
+          url = "https://github.com/can1357/oh-my-pi/releases/download/v${finalAttrs.version}/omp-darwin-arm64";
+          hash = "sha256-BFQaO6HyhhPrI6cH2TelsaTrgIY8gJVojbOwm4AjMF0=";
+        };
+      };
+      source =
+        sources.${stdenv.hostPlatform.system}
+          or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+    in
+    fetchurl source;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 $src $out/bin/omp
+
+    runHook postInstall
+  '';
+
+  # strip removes the embedded JS bundle from the bun-compiled binary
+  dontStrip = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  doInstallCheck = true;
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Coding agent for the terminal with LSP, debugging, and multi-provider LLM support";
+    homepage = "https://omp.sh";
+    changelog = "https://github.com/can1357/oh-my-pi/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.gdifolco ];
+    mainProgram = "omp";
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
