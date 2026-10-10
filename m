From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant-custom-components.flightradar24: init at 2.3.0
Date: Sat, 10 Oct 2026 21:41:25 +0000
Message-ID: <572609.patch.f0751c573f12@nixpkgs.nixlore.dev>
In-Reply-To: <572609@nixpkgs.nixlore.dev>
References: <572609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572609/commits/f0751c573f126e29dd314b3423aff9f8ed7186c8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flightradar24/package.nix                 | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/flightradar24/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
new file mode 100644
index 000000000000..99298258d965
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  flightradarapi,
+  pycountry,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "AlexandrErohin";
+  domain = "flightradar24";
+  version = "2.3.0";
+
+  src = fetchFromGitHub {
+    owner = "AlexandrErohin";
+    repo = "home-assistant-flightradar24";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PosY4XkONbQk+9w20TbbNT2q+JuoG0vacbsZ8HfRdg4=";
+  };
+
+  ignoreVersionRequirement = [
+    "FlightRadarAPI"
+    "pycountry"
+  ];
+
+  dependencies = [
+    flightradarapi
+    pycountry
+  ];
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Flightradar24 integration for Home Assistant";
+    homepage = "https://github.com/AlexandrErohin/home-assistant-flightradar24";
+    changelog = "https://github.com/AlexandrErohin/home-assistant-flightradar24/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
