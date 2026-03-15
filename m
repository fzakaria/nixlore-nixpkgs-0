From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.circadian_lighting: init at 2.1.6
Date: Sun, 15 Mar 2026 15:56:31 +0000
Message-ID: <500107.patch.6ea71db9e054@nixpkgs.nixlore.dev>
In-Reply-To: <500107@nixpkgs.nixlore.dev>
References: <500107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500107/commits/6ea71db9e0544901109331390045b596557e7fb8
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../circadian_lighting/package.nix            | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/circadian_lighting/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/circadian_lighting/package.nix b/pkgs/servers/home-assistant/custom-components/circadian_lighting/package.nix
new file mode 100644
index 000000000000..a3ce17d98791
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/circadian_lighting/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "claytonjn";
+  domain = "circadian_lighting";
+  version = "2.1.6";
+
+  src = fetchFromGitHub {
+    owner = "claytonjn";
+    repo = "hass-circadian_lighting";
+    tag = version;
+    hash = "sha256-6S1wIO6UgPdUPt9oDCzIb4duUOql4KgnTd6MjRhrSb0=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/claytonjn/hass-circadian_lighting/releases/tag/${src.tag}";
+    description = "Circadian Lighting custom component for Home Assistant";
+    homepage = "https://github.com/claytonjn/hass-circadian_lighting";
+    maintainers = with lib.maintainers; [ jpds ];
+    license = lib.licenses.asl20;
+  };
+}
