From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] home-assistant-custom-components.ecoflow_cloud: rename from hassio-ecoflow-cloud
Date: Sun, 26 Oct 2025 22:53:01 +0000
Message-ID: <456026.patch.86d96d42b771@nixpkgs.nixlore.dev>
In-Reply-To: <456026@nixpkgs.nixlore.dev>
References: <456026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456026/commits/86d96d42b77142ba1063fbbbacedd82ca010505f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches package attribute with manifest domain.
---
 .../ecoflow_cloud/package.nix                 | 38 +++++++++++++++++++
 .../hassio-ecoflow-cloud/package.nix          | 38 -------------------
 2 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-components/hassio-ecoflow-cloud/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
new file mode 100644
index 000000000000..c575a7ab9ba3
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  jsonpath-ng,
+  paho-mqtt,
+  protobuf,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "tolwi";
+  domain = "ecoflow_cloud";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "tolwi";
+    repo = "hassio-ecoflow-cloud";
+    tag = "v${version}";
+    hash = "sha256-CVm5+zLWN/ayhHRNFUr4PLwedwf4GJXvLOFgrh2qxAc=";
+  };
+
+  dependencies = [
+    jsonpath-ng
+    paho-mqtt
+    protobuf
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/tolwi/hassio-ecoflow-cloud/releases/tag/v${version}";
+    description = "Home Assistant component for EcoFlow Cloud";
+    homepage = "https://github.com/tolwi/hassio-ecoflow-cloud";
+    maintainers = with lib.maintainers; [ ananthb ];
+    # license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-components/hassio-ecoflow-cloud/package.nix b/pkgs/servers/home-assistant/custom-components/hassio-ecoflow-cloud/package.nix
deleted file mode 100644
index c575a7ab9ba3..000000000000
--- a/pkgs/servers/home-assistant/custom-components/hassio-ecoflow-cloud/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  jsonpath-ng,
-  paho-mqtt,
-  protobuf,
-  nix-update-script,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "tolwi";
-  domain = "ecoflow_cloud";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "tolwi";
-    repo = "hassio-ecoflow-cloud";
-    tag = "v${version}";
-    hash = "sha256-CVm5+zLWN/ayhHRNFUr4PLwedwf4GJXvLOFgrh2qxAc=";
-  };
-
-  dependencies = [
-    jsonpath-ng
-    paho-mqtt
-    protobuf
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    changelog = "https://github.com/tolwi/hassio-ecoflow-cloud/releases/tag/v${version}";
-    description = "Home Assistant component for EcoFlow Cloud";
-    homepage = "https://github.com/tolwi/hassio-ecoflow-cloud";
-    maintainers = with lib.maintainers; [ ananthb ];
-    # license = lib.licenses.asl20;
-  };
-}
