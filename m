From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant.custom-components.ac_infinity: init at 2.0.0
Date: Fri, 26 Sep 2025 20:54:26 +0000
Message-ID: <446447.patch.2082f4774949@nixpkgs.nixlore.dev>
In-Reply-To: <446447@nixpkgs.nixlore.dev>
References: <446447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446447/commits/2082f4774949d9370092b34e2d18f19d3f6c5f4b
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/ac_infinity/package.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/ac_infinity/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/ac_infinity/package.nix b/pkgs/servers/home-assistant/custom-components/ac_infinity/package.nix
new file mode 100644
index 000000000000..f3ce119aed00
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/ac_infinity/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "dalinicus";
+  domain = "ac_infinity";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "dalinicus";
+    repo = "homeassistant-acinfinity";
+    rev = "${version}";
+    hash = "sha256-Su2KE8pay8xguAb9VaorLoe4badFGM1bwgsTCmX6Nbg=";
+  };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Home Assistant integration for AC Infinity devices";
+    changelog = "https://github.com/dalinicus/homeassistant-acinfinity/releases/tag/v${version}";
+    homepage = "https://github.com/dalinicus/homeassistant-acinfinity";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+  };
+}
