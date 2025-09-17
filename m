From: "Julian Pinzer" <julian@jpinzer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.lovelace_gen: init at 0.1.3
Date: Wed, 17 Sep 2025 21:15:49 +0000
Message-ID: <443867.patch.86bb433dfa90@nixpkgs.nixlore.dev>
In-Reply-To: <443867@nixpkgs.nixlore.dev>
References: <443867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443867/commits/86bb433dfa900851f528d20f3a550e4619eff4f6
X-GitHub-Login: jpinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lovelace_gen/package.nix                  | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/lovelace_gen/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/lovelace_gen/package.nix b/pkgs/servers/home-assistant/custom-components/lovelace_gen/package.nix
new file mode 100644
index 000000000000..792f8d33f8a6
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/lovelace_gen/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  jinja2,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "thomasloven";
+  domain = "lovelace_gen";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "thomasloven";
+    repo = "hass-lovelace_gen";
+    tag = version;
+    hash = "sha256-YGqvdoOs9/Etfldoee3mgDQjtveLa/LovwX/IduYyjg=";
+  };
+
+  dependencies = [ jinja2 ];
+
+  meta = with lib; {
+    changelog = "https://github.com/thomasloven/hass-lovelace_gen/releases/tag/${version}";
+    description = "Improve the lovelace yaml parser for Home Assistant";
+    homepage = "https://github.com/thomasloven/hass-lovelace_gen";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jpinz ];
+  };
+}
