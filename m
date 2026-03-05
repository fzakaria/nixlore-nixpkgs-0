From: "hensoko" <hensoko@gssws.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.tibber_local: init at 2026.2.2
Date: Thu, 05 Mar 2026 22:59:56 +0000
Message-ID: <497013.patch.7f971a96e415@nixpkgs.nixlore.dev>
In-Reply-To: <497013@nixpkgs.nixlore.dev>
References: <497013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497013/commits/7f971a96e415843bc7640b77b7742943ab8abfde
X-GitHub-Login: hensoko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tibber_local/package.nix                  | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/tibber_local/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
new file mode 100644
index 000000000000..e79c5272f0e0
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  smllib,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "marq24";
+  domain = "tibber_local";
+  version = "2026.2.2";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha-tibber-pulse-local";
+    tag = version;
+    sha256 = "sha256-YHvhVAGOMkPwaxdQVv1cO6H8LitoG2PChOV1b8Z/4KU=";
+  };
+
+  dependencies = [
+    smllib
+  ];
+
+  meta = {
+    changelog = "https://github.com/marq24/ha-tibber-pulse-local/releases/tag/${version}";
+    description = "Home Assistant integration framework for (garbage collection) schedules";
+    homepage = "https://github.com/marq24/ha-tibber-pulse-local";
+    maintainers = with lib.maintainers; [ hensoko ];
+    license = lib.licenses.asl20;
+  };
+}
