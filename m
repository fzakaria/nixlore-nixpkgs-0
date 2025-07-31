From: "Nikita Uvarov" <uv.nikita@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.mitsubishi: init at 0.1.4
Date: Thu, 31 Jul 2025 14:55:08 +0000
Message-ID: <429868.patch.98e93c4bb9d8@nixpkgs.nixlore.dev>
In-Reply-To: <429868@nixpkgs.nixlore.dev>
References: <429868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429868/commits/98e93c4bb9d8d4f42bbf770cd436217f319b6848
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/mitsubishi/package.nix  | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix b/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix
new file mode 100644
index 000000000000..9ceb7a1c87da
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/mitsubishi/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  pymitsubishi,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pytest-homeassistant-custom-component,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "pymitsubishi";
+  domain = "mitsubishi";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "pymitsubishi";
+    repo = "homeassistant-mitsubishi";
+    tag = "v${version}";
+    hash = "sha256-cJBhIck33gyFTITQKlLZSdKDA3VXeVJFGcQoD49BgWQ=";
+  };
+
+  dependencies = [
+    pymitsubishi
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+    pytest-homeassistant-custom-component
+  ];
+
+  meta = with lib; {
+    description = "Home Assistant Mitsubishi Air Conditioner Integration";
+    changelog = "https://github.com/pymitsubishi/homeassistant-mitsubishi/releases/tag/v${version}";
+    homepage = "https://github.com/pymitsubishi/homeassistant-mitsubishi";
+    maintainers = with maintainers; [ uvnikita ];
+    license = licenses.mit;
+  };
+}
