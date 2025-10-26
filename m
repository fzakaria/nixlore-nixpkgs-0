From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] home-assistant-custom-components.opensprinkler: rename from hass-opensprinkler
Date: Sun, 26 Oct 2025 22:53:00 +0000
Message-ID: <456026.patch.61e9dd04186f@nixpkgs.nixlore.dev>
In-Reply-To: <456026@nixpkgs.nixlore.dev>
References: <456026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456026/commits/61e9dd04186f428fb87de3dbfee852a1180502fb
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches package attribute with manifest domain.
---
 .../hass-opensprinkler/package.nix            | 31 -------------------
 .../opensprinkler/package.nix                 | 31 +++++++++++++++++++
 2 files changed, 31 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix b/pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix
deleted file mode 100644
index 6ccad4dbafc2..000000000000
--- a/pkgs/servers/home-assistant/custom-components/hass-opensprinkler/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildHomeAssistantComponent,
-  pyopensprinkler,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "vinteo";
-  domain = "opensprinkler";
-  version = "1.5.2";
-
-  src = fetchFromGitHub {
-    owner = "vinteo";
-    repo = "hass-opensprinkler";
-    tag = "v${version}";
-    hash = "sha256-1wlknCsoLmin1b5uq0POjCZnzZB4styNPiaQWENZckc=";
-  };
-
-  dependencies = [
-    pyopensprinkler
-  ];
-
-  meta = {
-    changelog = "https://github.com/vinteo/hass-opensprinkler/releases/tag/${src.tag}";
-    description = "OpenSprinkler Integration for Home Assistant";
-    homepage = "https://github.com/vinteo/hass-opensprinkler";
-    maintainers = with lib.maintainers; [ jfly ];
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix b/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
new file mode 100644
index 000000000000..6ccad4dbafc2
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  pyopensprinkler,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "vinteo";
+  domain = "opensprinkler";
+  version = "1.5.2";
+
+  src = fetchFromGitHub {
+    owner = "vinteo";
+    repo = "hass-opensprinkler";
+    tag = "v${version}";
+    hash = "sha256-1wlknCsoLmin1b5uq0POjCZnzZB4styNPiaQWENZckc=";
+  };
+
+  dependencies = [
+    pyopensprinkler
+  ];
+
+  meta = {
+    changelog = "https://github.com/vinteo/hass-opensprinkler/releases/tag/${src.tag}";
+    description = "OpenSprinkler Integration for Home Assistant";
+    homepage = "https://github.com/vinteo/hass-opensprinkler";
+    maintainers = with lib.maintainers; [ jfly ];
+    license = lib.licenses.mit;
+  };
+}
