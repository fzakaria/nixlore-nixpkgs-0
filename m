From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ttfx: init at 0.5.1
Date: Fri, 13 Nov 2026 11:00:32 +0000
Message-ID: <587609.patch.61833c80f827@nixpkgs.nixlore.dev>
In-Reply-To: <587609@nixpkgs.nixlore.dev>
References: <587609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587609/commits/61833c80f827575f45b369c041280f11a1f79ca9
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ttfx is an ASCII and terminal animation effect framework and CLI tool.
It renders procedural effects and animations directly in the terminal
with high performance.

Assisted-by: Gemini CLI (gemini-3.8-flash)
Assisted-by: Claude Code (claude-opus-5-5)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/tt/ttfx/package.nix | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/tt/ttfx/package.nix

diff --git a/pkgs/by-name/tt/ttfx/package.nix b/pkgs/by-name/tt/ttfx/package.nix
new file mode 100644
index 000000000000..04efe556426f
--- /dev/null
+++ b/pkgs/by-name/tt/ttfx/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ttfx";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "omacom";
+    repo = "ttfx";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/cECljrthspJsg6fgWMm4QIv8V3FJLuP/pbZoRKFVAc=";
+  };
+
+  cargoHash = "sha256-xSv2a0Q1biE20cOHkSOADxFfRNYKH/1MNCA03hQX9pE=";
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # glibc picks its libm variant per CPU, so the bit-exact easing goldens drift by
+  # an ulp on some builders; upstream: omacom/ttfx#58 (issue omacom/ttfx#56)
+  checkFlags = lib.optionals stdenv.hostPlatform.isGnu [
+    "--skip=easing_matches_python_bit_exactly"
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd ttfx \
+      --bash <($out/bin/ttfx --print-completion bash) \
+      --zsh <($out/bin/ttfx --print-completion zsh)
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal text effects engine as a standalone CLI";
+    homepage = "https://github.com/omacom/ttfx";
+    changelog = "https://github.com/omacom/ttfx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    mainProgram = "ttfx";
+  };
+})
