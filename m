From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] home-assistant-custom-components.meshcore: init at 2.7.0
Date: Sun, 07 Sep 2025 12:20:16 +0000
Message-ID: <440915.patch.b2937059c55a@nixpkgs.nixlore.dev>
In-Reply-To: <440915@nixpkgs.nixlore.dev>
References: <440915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440915/commits/b2937059c55a563536dd76518af99b2c138e1d66
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/meshcore/package.nix    | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/meshcore/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/meshcore/package.nix b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
new file mode 100644
index 000000000000..3f87437585a0
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/meshcore/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  cachetools,
+  meshcore,
+  meshcore-cli,
+  paho-mqtt,
+  pynacl,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "meshcore-dev";
+  domain = "meshcore";
+  version = "2.7.0";
+
+  src = fetchFromGitHub {
+    owner = "meshcore-dev";
+    repo = "meshcore-ha";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DykWjoMVVKzDa05UtytrkwUej80zteZThi8E3e7M+ZU=";
+  };
+
+  dependencies = [
+    cachetools
+    meshcore
+    meshcore-cli
+    paho-mqtt
+    pynacl
+  ];
+
+  ignoreVersionRequirement = [
+    "meshcore"
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/meshcore-dev/meshcore-ha/releases/tag/${finalAttrs.src.tag}";
+    description = "Home Assistant integration for MeshCore";
+    homepage = "https://github.com/meshcore-dev/meshcore-ha/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.haylin ];
+  };
+})
