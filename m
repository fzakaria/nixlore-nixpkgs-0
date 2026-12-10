From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.tts_relay: init at 0.2.0
Date: Thu, 10 Dec 2026 09:34:42 +0000
Message-ID: <600254.patch.9af9719451b3@nixpkgs.nixlore.dev>
In-Reply-To: <600254@nixpkgs.nixlore.dev>
References: <600254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600254/commits/9af9719451b3d33fc449d416c769ee09891a4c3a
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/tts_relay/package.nix   | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/tts_relay/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/tts_relay/package.nix b/pkgs/servers/home-assistant/custom-components/tts_relay/package.nix
new file mode 100644
index 000000000000..f5d1df605c4c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/tts_relay/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  ffmpeg-headless,
+  # Test dependencies
+  home-assistant,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  owner = "charludo";
+  domain = "tts_relay";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    inherit (finalAttrs) owner;
+    repo = "hass-tts-relay";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ntp6EdIEyT/xAO6dg8yiDKWS0Smayag8rhM4Go/IPy8=";
+  };
+
+  nativeCheckInputs = [
+    ffmpeg-headless
+    home-assistant
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  env.PYTHONSAFEPATH = 1;
+
+  meta = {
+    changelog = "https://github.com/charludo/hass-tts-relay/releases/tag/${finalAttrs.src.tag}";
+    description = "Relay voice replies and announcements of one or more satellites to a media player";
+    homepage = "https://github.com/charludo/hass-tts-relay";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
