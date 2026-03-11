From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] home-assistant-custom-components.openplantbook: ini at 1.3.3
Date: Wed, 11 Mar 2026 00:47:38 +0000
Message-ID: <498684.patch.b15d753ca326@nixpkgs.nixlore.dev>
In-Reply-To: <498684@nixpkgs.nixlore.dev>
References: <498684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498684/commits/b15d753ca32657593a87e2ac384a6875b1799a86
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openplantbook/package.nix                 | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/openplantbook/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix b/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
new file mode 100644
index 000000000000..59a98e805ddf
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  json-timeseries,
+  openplantbook-sdk,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "olen";
+  domain = "openplantbook";
+  version = "1.3.3";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "home-assistant-openplantbook";
+    tag = "v${version}";
+    hash = "sha256-t4ZyY6zodCRJZTIqu7Rcfr7sRUmo5QarZU8y0lCKmWE=";
+  };
+
+  postPatch = ''
+    substituteInPlace custom_components/openplantbook/manifest.json \
+      --replace-fail "==" ">="
+  '';
+
+  dependencies = [
+    json-timeseries
+    openplantbook-sdk
+  ];
+
+  nativeCheckInputs = [
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Integration to search and fetch data from Openplantbook.io";
+    homepage = "https://github.com/Olen/home-assistant-openplantbook";
+    changelog = "https://github.com/Olen/home-assistant-openplantbook/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.gpl3Only;
+  };
+}
