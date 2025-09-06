From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.heatmiserneo: init at 3.2.2
Date: Sat, 06 Sep 2025 13:05:02 +0000
Message-ID: <440662.patch.2a89744178bb@nixpkgs.nixlore.dev>
In-Reply-To: <440662@nixpkgs.nixlore.dev>
References: <440662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440662/commits/2a89744178bbb9e25acc18a242e0a88c8862a6fd
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../heatmiserneo/package.nix                  | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/heatmiserneo/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/heatmiserneo/package.nix b/pkgs/servers/home-assistant/custom-components/heatmiserneo/package.nix
new file mode 100644
index 000000000000..6cf4923ab040
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/heatmiserneo/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  neohubapi,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "MindrustUK";
+  domain = "heatmiserneo";
+  version = "3.2.2";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "Heatmiser-for-home-assistant";
+    tag = "v${version}";
+    hash = "sha256-74VELIDrZOLnQELej0iwnXQIqZAdr0O5IrWWgOBW8zc=";
+  };
+
+  dependencies = [
+    neohubapi
+  ];
+
+  meta = {
+    changelog = "https://github.com/MindrustUK/Heatmiser-for-home-assistant/releases/tag/v${version}/docs/changelog.md";
+    description = "An integration for Home Assistant to add support for Heatmiser's Neo-Hub and 'Neo' range of products.";
+    homepage = "https://github.com/MindrustUK/Heatmiser-for-home-assistant";
+    maintainers = with lib.maintainers; [ graham33 ];
+    license = with lib.licenses; [
+      asl20
+      gpl2Only
+    ];
+  };
+}
