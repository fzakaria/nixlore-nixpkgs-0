From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.alphaess: fix filename
Date: Fri, 15 May 2026 13:20:48 +0000
Message-ID: <520440.patch.d640449acc6e@nixpkgs.nixlore.dev>
In-Reply-To: <520440@nixpkgs.nixlore.dev>
References: <520440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520440/commits/d640449acc6e2f4f754022e2f7ad29bd3a70a27c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use auto-calling, so it's package.nix, not default.nix.
---
 .../custom-components/alphaess/default.nix    | 29 -------------------
 .../custom-components/alphaess/package.nix    | 29 +++++++++++++++++++
 2 files changed, 29 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/alphaess/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-components/alphaess/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/alphaess/default.nix b/pkgs/servers/home-assistant/custom-components/alphaess/default.nix
deleted file mode 100644
index 0843db1e9e07..000000000000
--- a/pkgs/servers/home-assistant/custom-components/alphaess/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-  lib,
-  alphaessopenapi,
-}:
-buildHomeAssistantComponent rec {
-  owner = "CharlesGillanders";
-  domain = "alphaess";
-  version = "0.7.3";
-
-  src = fetchFromGitHub {
-    owner = "CharlesGillanders";
-    repo = "homeassistant-alphaESS";
-    tag = "v${version}";
-    hash = "sha256-xLZDmJMomk+C3l8+Of85vkbwrjQUnGlYL/UL31Kn5gc=";
-  };
-
-  dependencies = [
-    alphaessopenapi
-  ];
-
-  meta = {
-    description = "Monitor your energy generation, storage, and usage data using the official API from Alpha ESS";
-    homepage = "https://github.com/CharlesGillanders/homeassistant-alphaESS";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ benediktbroich ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-components/alphaess/package.nix b/pkgs/servers/home-assistant/custom-components/alphaess/package.nix
new file mode 100644
index 000000000000..0843db1e9e07
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/alphaess/package.nix
@@ -0,0 +1,29 @@
+{
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  lib,
+  alphaessopenapi,
+}:
+buildHomeAssistantComponent rec {
+  owner = "CharlesGillanders";
+  domain = "alphaess";
+  version = "0.7.3";
+
+  src = fetchFromGitHub {
+    owner = "CharlesGillanders";
+    repo = "homeassistant-alphaESS";
+    tag = "v${version}";
+    hash = "sha256-xLZDmJMomk+C3l8+Of85vkbwrjQUnGlYL/UL31Kn5gc=";
+  };
+
+  dependencies = [
+    alphaessopenapi
+  ];
+
+  meta = {
+    description = "Monitor your energy generation, storage, and usage data using the official API from Alpha ESS";
+    homepage = "https://github.com/CharlesGillanders/homeassistant-alphaESS";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ benediktbroich ];
+  };
+}
