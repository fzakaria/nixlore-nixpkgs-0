From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.alphaess: ini at 0.7.3
Date: Sat, 03 Jan 2026 14:59:39 +0000
Message-ID: <476619.patch.86c5c2375573@nixpkgs.nixlore.dev>
In-Reply-To: <476619@nixpkgs.nixlore.dev>
References: <476619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476619/commits/86c5c23755737a546f029efdac535ff8ba11b1f2
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/alphaess/default.nix    | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/alphaess/default.nix

diff --git a/pkgs/servers/home-assistant/custom-components/alphaess/default.nix b/pkgs/servers/home-assistant/custom-components/alphaess/default.nix
new file mode 100644
index 000000000000..0843db1e9e07
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/alphaess/default.nix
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
