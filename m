From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant-custom-components.scene_presets: Move to correct directory name
Date: Sun, 26 Oct 2025 08:51:57 +0000
Message-ID: <455757.patch.a390a7ff298d@nixpkgs.nixlore.dev>
In-Reply-To: <455757@nixpkgs.nixlore.dev>
References: <455757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455757/commits/a390a7ff298d21ed40517eb5d493a75940f10912
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hass-scene_presets/package.nix            | 33 -------------------
 .../scene_presets/package.nix                 | 33 +++++++++++++++++++
 2 files changed, 33 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/scene_presets/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix b/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix
deleted file mode 100644
index 9fc48a0a5b5e..000000000000
--- a/pkgs/servers/home-assistant/custom-components/hass-scene_presets/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  nix-update-script,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "Hypfer";
-  domain = "scene_presets";
-  version = "2.3.1";
-
-  src = fetchFromGitHub {
-    owner = "Hypfer";
-    repo = "hass-scene_presets";
-    tag = version;
-    hash = "sha256-ESu7+65IeXYZLLqlkRlJA7+Ggo+X+YoWcpmMQiNzOTM=";
-  };
-
-  postInstall = ''
-    mkdir -p "$out/custom_components/scene_presets/userdata/custom/assets"
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    changelog = "https://github.com/Hypfer/hass-scene_presets/releases/tag/${src.tag}";
-    description = "Hue-like scene presets for lights in Home Assistant";
-    homepage = "https://github.com/Hypfer/hass-scene_presets";
-    maintainers = with lib.maintainers; [ jpds ];
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix b/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix
new file mode 100644
index 000000000000..9fc48a0a5b5e
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/scene_presets/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "Hypfer";
+  domain = "scene_presets";
+  version = "2.3.1";
+
+  src = fetchFromGitHub {
+    owner = "Hypfer";
+    repo = "hass-scene_presets";
+    tag = version;
+    hash = "sha256-ESu7+65IeXYZLLqlkRlJA7+Ggo+X+YoWcpmMQiNzOTM=";
+  };
+
+  postInstall = ''
+    mkdir -p "$out/custom_components/scene_presets/userdata/custom/assets"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/Hypfer/hass-scene_presets/releases/tag/${src.tag}";
+    description = "Hue-like scene presets for lights in Home Assistant";
+    homepage = "https://github.com/Hypfer/hass-scene_presets";
+    maintainers = with lib.maintainers; [ jpds ];
+    license = lib.licenses.asl20;
+  };
+}
