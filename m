From: "Dan Lock" <codenil@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.pirate-weather: init at 1.8.3
Date: Wed, 01 Oct 2025 11:36:20 +0000
Message-ID: <447709.patch.8126f74a4245@nixpkgs.nixlore.dev>
In-Reply-To: <447709@nixpkgs.nixlore.dev>
References: <447709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447709/commits/8126f74a4245c3c99ac96d87352f1026d67edc9c
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pirate-weather/package.nix                | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
new file mode 100644
index 000000000000..05515a10dd4c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/pirate-weather/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  nix-update-script,
+  # Test dependencies
+  pytestCheckHook,
+  pytest-homeassistant-custom-component,
+  pytest-asyncio,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "Pirate-Weather";
+  domain = "pirateweather";
+  version = "1.8.3";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "pirate-weather-ha";
+    tag = "v${version}";
+    hash = "sha256-0IEuMuzTj6puUXYr815ZOn5pqu11R+uhKKsSVtxMvHM=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-homeassistant-custom-component
+    pytest-asyncio
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/Pirate-Weather/pirate-weather-ha/releases/tag/${src.tag}";
+    description = "Replacement for the default Dark Sky Home Assistant integration using Pirate Weather";
+    homepage = "https://github.com/Pirate-Weather/pirate-weather-ha";
+    maintainers = with lib.maintainers; [ CodedNil ];
+    license = lib.licenses.asl20;
+  };
+}
