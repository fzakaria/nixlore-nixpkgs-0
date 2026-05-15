From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.entity-notes: init at 3.3.4
Date: Fri, 15 May 2026 00:10:56 +0000
Message-ID: <520271.patch.ec45f1b5dcc9@nixpkgs.nixlore.dev>
In-Reply-To: <520271@nixpkgs.nixlore.dev>
References: <520271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520271/commits/ec45f1b5dcc97f10273167238eca0bec19c186a1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../entity-notes/package.nix                  | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/entity-notes/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix b/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
new file mode 100644
index 000000000000..5318b402b1c7
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  voluptuous,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "martindell";
+  domain = "entity_notes";
+  version = "3.3.4";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "ha-entity-notes";
+    tag = "v${version}";
+    hash = "sha256-5JKZ/KC2sSDQQeg3taLyuZdF6QJHdc7pJ1jaFD9S3kc=";
+  };
+
+  dependencies = [
+    voluptuous
+  ];
+
+  meta = {
+    description = "Home Assistant custom component for adding notes to entities";
+    homepage = "https://github.com/martindell/ha-entity-notes";
+    changelog = "https://github.com/martindell/ha-entity-notes/releases/tag/${src.tag}";
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.mit;
+  };
+}
