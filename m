From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.fmd: init at 1.2.2
Date: Sun, 29 Nov 2026 05:55:16 +0000
Message-ID: <594902.patch.047cc29e6b78@nixpkgs.nixlore.dev>
In-Reply-To: <594902@nixpkgs.nixlore.dev>
References: <594902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594902/commits/047cc29e6b78cf2f1128cdc0f22c89f5a769d210
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/fmd/package.nix         | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/fmd/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/fmd/package.nix b/pkgs/servers/home-assistant/custom-components/fmd/package.nix
new file mode 100644
index 000000000000..0d35f747b474
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/fmd/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  fmd-api,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "devinslick";
+  domain = "fmd";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "devinslick";
+    repo = "home-assistant-fmd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b+8PZuZBHI/La7YNse7tFdVK1g6WTCdKJttefVp+ru0=";
+  };
+
+  dependencies = [ fmd-api ];
+
+  ignoreVersionRequirement = [ "fmd-api" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Home Assistant integration for managing devices on FMD (Find My Device) servers";
+    homepage = "https://github.com/devinslick/home-assistant-fmd";
+    changelog = "https://github.com/devinslick/home-assistant-fmd/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.kilyanni ];
+  };
+})
