From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.xiaomi_miio_fan: init at 2026.8.0.0
Date: Mon, 19 Oct 2026 11:20:48 +0000
Message-ID: <575957.patch.6d93eff5695b@nixpkgs.nixlore.dev>
In-Reply-To: <575957@nixpkgs.nixlore.dev>
References: <575957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575957/commits/6d93eff5695b88a77c07509d7d0a7c83ccb5a626
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xiaomi_miio_fan/package.nix               | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/xiaomi_miio_fan/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_miio_fan/package.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_miio_fan/package.nix
new file mode 100644
index 000000000000..1ae4aa2adcc9
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/xiaomi_miio_fan/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  construct,
+  python-miio,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "syssi";
+  domain = "xiaomi_miio_fan";
+  version = "2026.8.0.0";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "xiaomi_fan";
+    tag = finalAttrs.version;
+    hash = "sha256-ad70/bcLis+ZEGqAyQY0P7YX09A/pyQ/nlRdBGt2IOQ=";
+  };
+
+  dependencies = [
+    construct
+    python-miio
+  ];
+
+  ignoreVersionRequirement = [ "construct" ];
+
+  meta = {
+    description = "Home Assistant integration for Xiaomi Mi Smart Fans";
+    homepage = "https://github.com/syssi/xiaomi_fan";
+    changelog = "https://github.com/syssi/xiaomi_fan/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
