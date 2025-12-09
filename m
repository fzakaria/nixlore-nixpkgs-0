From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.thewatchman: init at 0.7.0-beta.1
Date: Tue, 09 Dec 2025 00:34:56 +0000
Message-ID: <469133.patch.df21a867c746@nixpkgs.nixlore.dev>
In-Reply-To: <469133@nixpkgs.nixlore.dev>
References: <469133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469133/commits/df21a867c7465def8d1fc5dc930f26c3ca17bd1a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/thewatchman/package.nix | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/thewatchman/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix b/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
new file mode 100644
index 000000000000..af7339976dfc
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/thewatchman/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  prettytable,
+  pytest-cov-stub,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "dummylabs";
+  domain = "watchman";
+  version = "0.7.0-beta.1";
+
+  src = fetchFromGitHub {
+    owner = "dummylabs";
+    repo = "thewatchman";
+    tag = "v${version}";
+    hash = "sha256-U2AYxQ37XQocHcnY2Uv9Lhu0LmEZhhcGdO29i565tBM=";
+  };
+
+  postPatch = ''
+    substituteInPlace custom_components/watchman/manifest.json \
+      --replace-fail "prettytable==3.12.0" "prettytable"
+
+    substituteInPlace tests/{__init__,test_{action,regex,report}}.py \
+      --replace-fail "/workspaces/thewatchman/" ""
+  '';
+
+  dontBuild = true;
+
+  dependencies = [
+    prettytable
+  ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Keep track of missing entities and services in your config files";
+    homepage = "https://github.com/dummylabs/thewatchman";
+    maintainers = with maintainers; [ SuperSandro2000 ];
+    license = licenses.mit;
+  };
+}
