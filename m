From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant-custom-components.rako: init at 0.6.0
Date: Sun, 07 Sep 2025 12:39:24 +0000
Message-ID: <440921.patch.9e18aad832fb@nixpkgs.nixlore.dev>
In-Reply-To: <440921@nixpkgs.nixlore.dev>
References: <440921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440921/commits/9e18aad832fb290ecf94f302ce84b20eda6b8704
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/rako/package.nix        | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/rako/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/rako/package.nix b/pkgs/servers/home-assistant/custom-components/rako/package.nix
new file mode 100644
index 000000000000..ea774d24eeb9
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/rako/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildHomeAssistantComponent,
+  python-rako-2025,
+  nix-update-script,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "SimonLeigh";
+  domain = "rako";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "SimonLeigh";
+    repo = "hacs_rako";
+    rev = "df4e9ba7d75ff877a5a555a0d9e5666b5741b918";
+    hash = "sha256-8isOyJiUnd5RTA+s9P3bnQX9dzTTKYGH106Hi1Jgetg=";
+  };
+
+  dependencies = [ python-rako-2025 ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Home Assistant integration for Rako lighting systems";
+    changelog = "https://github.com/SimonLeigh/hacs_rako/releases/tag/v${version}";
+    homepage = "https://github.com/SimonLeigh/hacs_rako";
+    license = licenses.mit;
+    maintainers = with maintainers; [ graham33 ];
+  };
+}
