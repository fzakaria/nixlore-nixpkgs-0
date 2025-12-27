From: "Maximilian Stock" <mxmlnstock@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ha-hoymiles-wifi: init at 0.5.1
Date: Sat, 27 Dec 2025 21:10:42 +0000
Message-ID: <474630.patch.7e416bdda52f@nixpkgs.nixlore.dev>
In-Reply-To: <474630@nixpkgs.nixlore.dev>
References: <474630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474630/commits/7e416bdda52f5b7b1fb8165fb45b7226d17ac129
X-GitHub-Login: maximumstock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hoymiles_wifi/package.nix                 | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/hoymiles_wifi/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hoymiles_wifi/package.nix b/pkgs/servers/home-assistant/custom-components/hoymiles_wifi/package.nix
new file mode 100644
index 000000000000..f9339fdf302e
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/hoymiles_wifi/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  pytestCheckHook,
+  buildHomeAssistantComponent,
+  hoymiles-wifi,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "suaveolent";
+  domain = "hoymiles_wifi";
+  version = "0.5.1";
+
+  src = fetchFromGitHub {
+    owner = "suaveolent";
+    repo = "ha-hoymiles-wifi";
+    tag = "v${version}";
+    hash = "sha256-6NxsnRAo8KjlKYfyqosdS0Q34j0KBNNRUWbZmQOvxJk=";
+  };
+
+  dependencies = [ hoymiles-wifi ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/suaveolent/ha-hoymiles-wifi/releases/tag/${src.tag}";
+    description = "Home Assistant custom component for Hoymiles DTUs and the HMS-XXXXW-2T microinverters";
+    homepage = "https://github.com/suaveolent/ha-hoymiles-wifi";
+    maintainers = with lib.maintainers; [ maximumstock ];
+    license = lib.licenses.mit;
+  };
+}
