From: "Dan Lock" <codenil@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] home-assistant-custom-components.pirate-weather: init at 1.8.3
Date: Fri, 26 Dec 2025 18:41:48 +0000
Message-ID: <474396.patch.de60fa83682a@nixpkgs.nixlore.dev>
In-Reply-To: <474396@nixpkgs.nixlore.dev>
References: <474396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474396/commits/de60fa83682ab6c0292bfe3b12e6a37f3bce088a
X-GitHub-Login: kfiz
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
