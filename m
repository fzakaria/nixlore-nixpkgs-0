From: "Bartosz Stebel" <bartoszstebel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.econet300: init at 1.3.0
Date: Mon, 10 Aug 2026 20:55:01 +0000
Message-ID: <551269.patch.d4969380d2b4@nixpkgs.nixlore.dev>
In-Reply-To: <551269@nixpkgs.nixlore.dev>
References: <551269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551269/commits/d4969380d2b4f30c50d9e9b5662576ace6c95a71
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/econet300/package.nix   | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/econet300/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/econet300/package.nix b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
new file mode 100644
index 000000000000..884ae505cff6
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+}:
+
+buildHomeAssistantComponent (finalAttrs: {
+  version = "1.3.0";
+  domain = "econet300";
+  owner = "jontofront";
+
+  src = fetchFromGitHub {
+    owner = "jontofront";
+    repo = "ecoNET-300-Home-Assistant-Integration";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-E5C0onRXNlzxwqz/Z653CRi/xT8FA+uOWiwOX3rkdlg=";
+  };
+
+  meta = {
+    changelog = "https://github.com/jontofront/ecoNET-300-Home-Assistant-Integration/releases/tag/v${finalAttrs.version}";
+    description = "Home Assistant component for Plum ecoNET300 devices";
+    homepage = "https://github.com/jontofront/ecoNET-300-Home-Assistant-Integration";
+    maintainers = with lib.maintainers; [ implr ];
+    license = lib.licenses.unfree;
+  };
+})
