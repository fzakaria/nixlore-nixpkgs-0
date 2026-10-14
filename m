From: "en" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] programs/zsh: add zsh-ai natural language command generator
Date: Wed, 14 Oct 2026 19:35:18 +0000
Message-ID: <574117.patch.08cdfdebda59@nixpkgs.nixlore.dev>
In-Reply-To: <574117@nixpkgs.nixlore.dev>
References: <574117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574117/commits/08cdfdebda5934c7f6c4bab792deedb707bfb17d
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: en <54501296+2hexed@users.noreply.github.com>
---
 nixos/modules/programs/zsh/zsh-ai.nix | 146 ++++++++++++++++++++++++++
 pkgs/by-name/zs/zsh-ai/package.nix    |  37 +++++++
 2 files changed, 183 insertions(+)
 create mode 100644 nixos/modules/programs/zsh/zsh-ai.nix
 create mode 100644 pkgs/by-name/zs/zsh-ai/package.nix

diff --git a/nixos/modules/programs/zsh/zsh-ai.nix b/nixos/modules/programs/zsh/zsh-ai.nix
new file mode 100644
index 000000000000..4f14c3889655
--- /dev/null
+++ b/nixos/modules/programs/zsh/zsh-ai.nix
@@ -0,0 +1,146 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.zsh.zsh-ai;
+  zshAiPkg = pkgs.zsh-ai;
+in
+{
+  options.programs.zsh.zsh-ai = {
+    enable = lib.mkEnableOption "zsh-ai natural language shell command generator";
+
+    provider = lib.mkOption {
+      type = lib.types.enum [
+        "anthropic"
+        "openai"
+        "ollama"
+        "apfel"
+        "gemini"
+        "qwen"
+        "grok"
+        "mistral"
+        "custom"
+      ];
+      default = "ollama";
+      description = "The AI provider backend to use for zsh-ai.";
+    };
+
+    trigger = lib.mkOption {
+      type = lib.types.str;
+      default = "# ";
+      description = "The inline prompt trigger string for zsh-ai.";
+    };
+
+    commentHook = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "Whether to use the inline comment hook. If false, only explicit 'zsh-ai \"...\"' commands work.";
+    };
+
+    promptExtend = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "Prefer rg over grep, fd over find, and bat over cat.";
+      description = "Additional instructions to extend the system prompt without replacing built-in command rules.";
+    };
+
+    # Provider-specific settings from the upstream README
+    ollama = {
+      model = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "gemma4:e2b-it-qat";
+        description = "Model name for Ollama.";
+      };
+      url = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "http://localhost:11434";
+        description = "Base URL for Ollama server (no /v1 suffix).";
+      };
+    };
+
+    openai = {
+      model = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = "Model name for OpenAI or compatible endpoints.";
+      };
+      url = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        description = "Full endpoint URL for OpenAI-compatible servers.";
+      };
+      thinking = lib.mkOption {
+        type = lib.types.nullOr lib.types.enum [
+          "0"
+          "1"
+        ];
+        default = null;
+        description = "Maps to chat_template_kwargs.enable_thinking for supported servers.";
+      };
+      reasoningEffort = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "none";
+        description = "Reasoning effort parameter for supported models.";
+      };
+      maxTokens = lib.mkOption {
+        type = lib.types.nullOr lib.types.ints.positive;
+        default = null;
+        example = 256;
+        description = "Maximum token limit for model outputs.";
+      };
+    };
+
+    apfel = {
+      url = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
+        default = null;
+        example = "http://127.0.0.1:11435/v1/chat/completions";
+        description = "Loopback endpoint URL for Apple on-device Apfel service.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    programs.zsh.interactiveShellInit = ''
+      export ZSH_AI_PROVIDER="${cfg.provider}"
+      export ZSH_AI_TRIGGER="${cfg.trigger}"
+      export ZSH_AI_COMMENT_HOOK="${toString cfg.commentHook}"
+      ${lib.optionalString (
+        cfg.promptExtend != null
+      ) ''export ZSH_AI_PROMPT_EXTEND="${cfg.promptExtend}"''}
+
+      # Ollama configurations
+      ${lib.optionalString (
+        cfg.ollama.model != null
+      ) ''export ZSH_AI_OLLAMA_MODEL="${cfg.ollama.model}"''}
+      ${lib.optionalString (cfg.ollama.url != null) ''export ZSH_AI_OLLAMA_URL="${cfg.ollama.url}"''}
+
+      # OpenAI / compatible configurations
+      ${lib.optionalString (
+        cfg.openai.model != null
+      ) ''export ZSH_AI_OPENAI_MODEL="${cfg.openai.model}"''}
+      ${lib.optionalString (cfg.openai.url != null) ''export ZSH_AI_OPENAI_URL="${cfg.openai.url}"''}
+      ${lib.optionalString (
+        cfg.openai.thinking != null
+      ) ''export ZSH_AI_OPENAI_THINKING="${cfg.openai.thinking}"''}
+      ${lib.optionalString (
+        cfg.openai.reasoningEffort != null
+      ) ''export ZSH_AI_OPENAI_REASONING_EFFORT="${cfg.openai.reasoningEffort}"''}
+      ${lib.optionalString (
+        cfg.openai.maxTokens != null
+      ) ''export ZSH_AI_OPENAI_MAX_TOKENS="${toString cfg.openai.maxTokens}"''}
+
+      # Apfel configuration
+      ${lib.optionalString (cfg.apfel.url != null) ''export ZSH_AI_APFEL_URL="${cfg.apfel.url}"''}
+
+      source ${zshAiPkg}/share/zsh-ai/zsh-ai.plugin.zsh
+    '';
+  };
+}
diff --git a/pkgs/by-name/zs/zsh-ai/package.nix b/pkgs/by-name/zs/zsh-ai/package.nix
new file mode 100644
index 000000000000..dc3de371bd16
--- /dev/null
+++ b/pkgs/by-name/zs/zsh-ai/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "zsh-ai";
+  version = "0.11.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "matheusml";
+    repo = "zsh-ai";
+    rev = "v${version}";
+    sha256 = "sha256-yN2+VmxXzBcJzLc0Ml1omJcUOftYe4CXkAAGUXC7txk=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m644 zsh-ai.plugin.zsh $out/share/zsh-ai/zsh-ai.plugin.zsh
+    cp -r lib $out/share/zsh-ai/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Natural language shell command generator for Zsh using AI";
+    homepage = "https://github.com/matheusml/zsh-ai";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ _2hexed ];
+  };
+}
