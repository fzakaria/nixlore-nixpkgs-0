From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.mass-queue: init at 0.10.1
Date: Sat, 11 Apr 2026 03:01:25 +0000
Message-ID: <508814.patch.83f1f410878b@nixpkgs.nixlore.dev>
In-Reply-To: <508814@nixpkgs.nixlore.dev>
References: <508814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508814/commits/83f1f410878bf051e073ea3ca4467cd2f3c464e8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/mass-queue/package.nix  | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/mass-queue/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
new file mode 100644
index 000000000000..333f562ecead
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  music-assistant-client,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "droans";
+  domain = "mass_queue";
+  version = "0.10.1";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "mass_queue";
+    tag = "v${version}";
+    hash = "sha256-Q41/DAwXByeq0Qim3U735XYpLsI2DQqe5r1mJ3N/I2w=";
+  };
+
+  dependencies = [
+    music-assistant-client
+  ];
+
+  # tests are being fixed in https://github.com/droans/mass_queue/pull/107
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/droans/mass_queue/releases/tag/${src.tag}";
+    description = "Actions to control player queues for Music Assistant";
+    homepage = "https://github.com/droans/mass_queue";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.mit;
+  };
+}
