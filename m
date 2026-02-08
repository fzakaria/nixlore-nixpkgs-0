From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.battery_notes: init at 3.3.0
Date: Sun, 08 Feb 2026 19:54:17 +0000
Message-ID: <488436.patch.707b63d8513e@nixpkgs.nixlore.dev>
In-Reply-To: <488436@nixpkgs.nixlore.dev>
References: <488436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488436/commits/707b63d8513e7b8989b5bbc38c3a5f6fc2840194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../battery_notes/package.nix                 | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/battery_notes/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
new file mode 100644
index 000000000000..3ef33f9c3d60
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "andrew-codechimp";
+  domain = "battery_notes";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "HA-Battery-Notes";
+    tag = version;
+    hash = "sha256-WOSWiWojT0pUhKvnl7qGvk6IHjENOy1rr0SFpTaQ0yI=";
+  };
+
+  # has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Home Assistant integration to provide battery details of devices";
+    homepage = "https://github.com/andrew-codechimp/HA-Battery-Notes";
+    changelog = "https://github.com/andrew-codechimp/HA-Battery-Notes/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.mit;
+  };
+}
