From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <git@baksa.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.miheater: init at 2.1.2
Date: Fri, 18 Sep 2026 20:01:12 +0000
Message-ID: <564701.patch.798d771dd71f@nixpkgs.nixlore.dev>
In-Reply-To: <564701@nixpkgs.nixlore.dev>
References: <564701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564701/commits/798d771dd71fe318b2aa558aba06567e6cb91e09
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/miheater/package.nix    | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/custom-components/miheater/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/miheater/package.nix b/pkgs/servers/home-assistant/custom-components/miheater/package.nix
new file mode 100644
index 000000000000..eed78cbfd7e9
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-components/miheater/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildHomeAssistantComponent,
+  fetchFromGitHub,
+  python-miio,
+}:
+
+buildHomeAssistantComponent rec {
+  owner = "ee02217";
+  domain = "miheater";
+  version = "2.1.2";
+
+  src = fetchFromGitHub {
+    inherit owner;
+    repo = "homeassistant-mi-heater";
+    tag = version;
+    hash = "sha256-NyIToqXOUUG2aitAyz1Xbh1NQsoTRNK6OSw+i1Rwz1I=";
+  };
+
+  dependencies = [
+    python-miio
+  ];
+
+  meta = {
+    description = "Home Assistant integration for MiHeaters";
+    homepage = "https://github.com/ee02217/homeassistant-mi-heater";
+    changelog = "https://github.com/ee02217/homeassistant-mi-heater/releases/tag/${version}";
+    maintainers = with lib.maintainers; [ baksa ];
+  };
+}
