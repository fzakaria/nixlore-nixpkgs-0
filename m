From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.grocery_categorize: init at 0.1.0
Date: Thu, 10 Dec 2026 09:35:57 +0000
Message-ID: <600255.patch.1a675577e4b9@nixpkgs.nixlore.dev>
In-Reply-To: <600255@nixpkgs.nixlore.dev>
References: <600255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600255/commits/1a675577e4b95cd2aee73bbc37972d2dcf2175f5
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grocery_categorize/package.nix            | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/grocery_categorize/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/grocery_categorize/package.nix b/pkgs/servers/home-assistant/custom-components/grocery_categorize/package.nix
new file mode 100644
index 000000000000..16faccda00d9
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/grocery_categorize/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  rapidfuzz,
+  # Test dependencies
+  home-assistant,
+  home-assistant-frontend,
+  ical,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "charludo";
+  domain = "grocery_categorize";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "hass-grocery-categorize";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-B53DcHjgvzCahr37b5J0FoYP0w8XXm8N/+tKGPTCrBQ=";
+  };
+
+  dependencies = [
+    rapidfuzz
+  ];
+
+  ignoreVersionRequirement = [
+    "rapidfuzz"
+  ];
+
+  nativeCheckInputs = [
+    home-assistant
+    home-assistant-frontend
+    ical
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  env.PYTHONSAFEPATH = 1;
+
+  meta = {
+    changelog = "https://github.com/charludo/hass-grocery-categorize/releases/tag/${finalAttrs.src.tag}";
+    description = "Sort a shopping list into supermarket sections, per store";
+    homepage = "https://github.com/charludo/hass-grocery-categorize";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
