From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.gtfs-realtime: init at 0.3.2
Date: Mon, 09 Mar 2026 20:39:53 +0000
Message-ID: <498348.patch.ce0d6e4b394d@nixpkgs.nixlore.dev>
In-Reply-To: <498348@nixpkgs.nixlore.dev>
References: <498348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498348/commits/ce0d6e4b394dc764503592cb7f331f9eb472d906
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gtfs-realtime/package.nix                 | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
new file mode 100644
index 000000000000..a40b1d009632
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  gtfs-station-stop,
+  pytest-cov-stub,
+  pytest-freezer,
+  pytest-homeassistant-custom-component,
+  pytestCheckHook,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "bcpearce";
+  domain = "gtfs_realtime";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "bcpearce";
+    repo = "homeassistant-gtfs-realtime";
+    tag = version;
+    hash = "sha256-G3OtDoF+td7IC+zVXJ+c/chdtYMoq6cStZ3dV8eyUZI=";
+  };
+
+  dependencies = [ gtfs-station-stop ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-freezer
+    pytest-homeassistant-custom-component
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # upstream snapshot is stale
+    "test_diagnostics"
+  ];
+
+  ignoreVersionRequirement = [ "gtfs_station_stop" ];
+
+  meta = {
+    changelog = "https://github.com/bcpearce/homeassistant-gtfs-realtime/releases/tag/${src.tag}";
+    description = "GTFS Realtime transit arrivals for Home Assistant";
+    homepage = "https://github.com/bcpearce/homeassistant-gtfs-realtime";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+}
