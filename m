From: "Andrew Zah" <zah@andrewzah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex-relay: init at 0.5.6
Date: Thu, 02 Jul 2026 07:01:09 +0000
Message-ID: <537700.patch.282a60e576bc@nixpkgs.nixlore.dev>
In-Reply-To: <537700@nixpkgs.nixlore.dev>
References: <537700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537700/commits/282a60e576bc1f11d8c50d300444218c58a81064
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex-relay/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/co/codex-relay/package.nix

diff --git a/pkgs/by-name/co/codex-relay/package.nix b/pkgs/by-name/co/codex-relay/package.nix
new file mode 100644
index 000000000000..157c2816e0ba
--- /dev/null
+++ b/pkgs/by-name/co/codex-relay/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "codex-relay";
+  version = "0.5.6";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MetaFARS";
+    repo = "codex-relay";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JjrtQev2lujweV3dNiPC5ZV+LTPHX4BjWASfrI4/zy8=";
+  };
+
+  cargoHash = "sha256-Ihdm2GhUhxlZw61w01Nakod4ZIAdHeBv2rCCrMQrC7I=";
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Responses API ↔  Chat Completions translation bridge for Codex CLI";
+    longDescription = ''
+      A lightweight Rust proxy that translates the OpenAI Responses API
+      (used by Codex CLI) into the Chat Completions API, letting Codex work
+      with any OpenAI-compatible provider —  DeepSeek, Kimi, Qwen, Mistral,
+      Groq, xAI, OpenRouter, and more.
+    '';
+    homepage = "https://github.com/MetaFARS/codex-relay";
+    changelog = "https://github.com/MetaFARS/codex-relay/releases/tag/v${finalAttrs.version}";
+    license = licenses.mit;
+    mainProgram = "codex-relay";
+    maintainers = [ maintainers.andrewzah ];
+  };
+})
