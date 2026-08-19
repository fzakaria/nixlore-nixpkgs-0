From: "Samuel Hopstock" <masrepus97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] home-assistant-custom-components.custom_icons: Init at 1.0.2
Date: Wed, 19 Aug 2026 10:13:17 +0000
Message-ID: <554240.patch.2906542726dd@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/2906542726dd878a64e18996a831d4aa08348230
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++++
 .../custom_icons/package.nix                  | 26 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/custom_icons/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6544a8f095d2..ca5643a0cc9b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17753,6 +17753,11 @@
     githubId = 29855073;
     name = "Michael Colicchia";
   };
+  Masrepus = {
+    github = "Masrepus";
+    githubId = 6538121;
+    name = "Samuel Hopstock";
+  };
   masrlinu = {
     github = "masrlinu";
     githubId = 5259918;
diff --git a/pkgs/servers/home-assistant/custom-components/custom_icons/package.nix b/pkgs/servers/home-assistant/custom-components/custom_icons/package.nix
new file mode 100644
index 000000000000..9b4bef2b9c63
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/custom_icons/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "thomasloven";
+  domain = "custom_icons";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "hass-custom_icons";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RJ9lfEFzKIFacOkOBlpS+7YJjHFxxRNmOQtIxt0Z8ks=";
+  };
+
+  meta = {
+    description = "Home Assistant custom component for loading custom SVG icons";
+    homepage = "https://github.com/thomasloven/hass-custom_icons";
+    changelog = "https://github.com/thomasloven/hass-custom_icons/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Masrepus ];
+  };
+})
