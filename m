From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/53] home-assistant-custom-components.hass_web_proxy: init at 0.0.3
Date: Thu, 04 Sep 2025 14:04:16 +0000
Message-ID: <440176.patch.f7bd484ae279@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/f7bd484ae279aca5240fc59e7746bd98cb77193b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hass_web_proxy/package.nix                | 57 +++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hass_web_proxy/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hass_web_proxy/package.nix b/pkgs/servers/home-assistant/custom-components/hass_web_proxy/package.nix
new file mode 100644
index 000000000000..7859ce582bc6
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hass_web_proxy/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  fetchpatch,
+  hass-web-proxy-lib,
+  urlmatch,
+  pytestCheckHook,
+  pytest-aiohttp,
+  pytest-cov-stub,
+  pytest-freezer,
+  pytest-homeassistant-custom-component,
+  pytest-timeout,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "dermotduffy";
+  domain = "hass_web_proxy";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "dermotduffy";
+    repo = "hass-web-proxy-integration";
+    tag = "v${version}";
+    hash = "sha256-qtiea0L0Zw0CtrUpuPjS/DuBzlV61v6K4SARzHGGgUY=";
+  };
+
+  patches = [
+    (fetchpatch {
+      # https://github.com/dermotduffy/hass-web-proxy-integration/pull/106
+      url = "https://github.com/dermotduffy/hass-web-proxy-integration/commit/77964d49fd6e9d7aefe0cd9c19226a80477dc909.patch";
+      hash = "sha256-PZBRHVoHXMiELHitmj+YmgVSQiOqEmyP4o3MBc1Yjsg=";
+    })
+  ];
+
+  dependencies = [
+    hass-web-proxy-lib
+    urlmatch
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-aiohttp
+    pytest-cov-stub
+    pytest-freezer
+    pytest-homeassistant-custom-component
+    pytest-timeout
+  ];
+
+  meta = {
+    changelog = "https://github.com/dermotduffy/hass-web-proxy-integration/releases/tag/${src.tag}";
+    description = "Home Assistant Web Proxy";
+    homepage = "https://github.com/dermotduffy/hass-web-proxy-integration";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
