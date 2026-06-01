From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.llm_intents: init at 1.8.1
Date: Mon, 01 Jun 2026 16:37:55 +0000
Message-ID: <526777.patch.9a5b173894f9@nixpkgs.nixlore.dev>
In-Reply-To: <526777@nixpkgs.nixlore.dev>
References: <526777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526777/commits/9a5b173894f93158ad729eb0db48f34c8b6e5fad
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/llm_intents/package.nix | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/llm_intents/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
new file mode 100644
index 000000000000..0fd034413066
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  sympy,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-freezer,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "skye-harris";
+  domain = "llm_intents";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "llm_intents";
+    tag = finalAttrs.version;
+    hash = "sha256-KIC9rDu2AKSLlW0lNXR05AyhreAnFAhNuNRlqdZwy5w=";
+  };
+
+  dependencies = [
+    sympy
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-freezer
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/skye-harris/llm_intents/releases/tag/${finalAttrs.src.tag}";
+    description = "Exposes internet search tools for use by LLM-backed Assist in Home Assistant";
+    homepage = "https://github.com/skye-harris/llm_intents";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jpds ];
+  };
+})
