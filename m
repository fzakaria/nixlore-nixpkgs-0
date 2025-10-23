From: "Larsianer" <lars@feilberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.sws12500: init at 1.6.6
Date: Thu, 23 Oct 2025 19:05:58 +0000
Message-ID: <454998.patch.c7b369c0084b@nixpkgs.nixlore.dev>
In-Reply-To: <454998@nixpkgs.nixlore.dev>
References: <454998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454998/commits/c7b369c0084b894a1d3a03fb7575b7321ee7d1e3
X-GitHub-Login: Larsianer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/sws12500/package.nix    | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/sws12500/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/sws12500/package.nix b/pkgs/servers/home-assistant/custom-components/sws12500/package.nix
new file mode 100644
index 000000000000..b74741f3873b
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/sws12500/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "schizza";
+  domain = "sws12500";
+  version = "1.6.6";
+
+  src = fetchFromGitHub {
+    owner = "schizza";
+    repo = "sws-12500-custom-component";
+    tag = "v${version}";
+    hash = "sha256-AH2ljZcsCXBZmmJc+97U03X2jqJlWQQTl9fmcGBtyrA=";
+  };
+
+  meta = {
+    changelog = "https://github.com/schizza/sws-12500-custom-component/releases/tag/${src.tag}";
+    description = "Integrates your Sencor SWS 12500 or 16600, GARNI, BRESSER weather stations seamlessly into Home Assistant";
+    homepage = "https://github.com/schizza/sws-12500-custom-component";
+    maintainers = with lib.maintainers; [ larsianer ];
+    license = lib.licenses.mit;
+  };
+}
