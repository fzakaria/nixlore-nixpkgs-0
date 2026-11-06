From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] home-assistant: add script to update custom-components and custom-lovelace-modules
Date: Fri, 06 Nov 2026 01:25:07 +0000
Message-ID: <583840.patch.e997d4016f9f@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/e997d4016f9fce39d0f3a9e58ccfc3e231b3b03f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...date-custom-components-custom-lovelace-modules.sh | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100755 pkgs/servers/home-assistant/update-custom-components-custom-lovelace-modules.sh

diff --git a/pkgs/servers/home-assistant/update-custom-components-custom-lovelace-modules.sh b/pkgs/servers/home-assistant/update-custom-components-custom-lovelace-modules.sh
new file mode 100755
index 000000000000..5add39ecf4d0
--- /dev/null
+++ b/pkgs/servers/home-assistant/update-custom-components-custom-lovelace-modules.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p nix-update
+
+cd "${BASH_SOURCE[0]%/*}/../../.." || exit 5
+
+for package_set in custom-components custom-lovelace-modules themes; do
+  for package in pkgs/servers/home-assistant/"$package_set"/*; do
+    while (( $(jobs -rp | wc -l) >= 5 )); do wait -n; done
+    nix-update --build --commit "home-assistant-$package_set.${package##*/}" &
+  done
+done
+wait
