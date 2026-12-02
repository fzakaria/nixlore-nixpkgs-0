From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pm5-ble-bridge: init at 4.23346
Date: Wed, 02 Dec 2026 10:57:42 +0000
Message-ID: <596552.patch.f9ccc2fbca9d@nixpkgs.nixlore.dev>
In-Reply-To: <596552@nixpkgs.nixlore.dev>
References: <596552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596552/commits/f9ccc2fbca9d03f36ab5e2d81ce2899244f4dd06
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pm/pm5-ble-bridge/package.nix | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pm/pm5-ble-bridge/package.nix

diff --git a/pkgs/by-name/pm/pm5-ble-bridge/package.nix b/pkgs/by-name/pm/pm5-ble-bridge/package.nix
new file mode 100644
index 000000000000..039e2549c643
--- /dev/null
+++ b/pkgs/by-name/pm/pm5-ble-bridge/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  proxmark3,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "pm5-ble-bridge";
+  # The bridge ships with the Proxmark3 client and follows its releases.
+  inherit (proxmark3) version src;
+  pyproject = false;
+
+  dependencies = [ python3Packages.bleak ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 client/pm5_ble_bridge.py $out/bin/pm5-ble-bridge
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/pm5-ble-bridge --help > /dev/null
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Bridge the BLE link of a Proxmark5 battery/wireless module to a TCP port or PTY for the Proxmark3 client";
+    homepage = "https://github.com/RfidResearchGroup/proxmark3/blob/master/doc/md/PM5_Start_Here/PM5-BWM-USAGE.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ tioan ];
+    mainProgram = "pm5-ble-bridge";
+    platforms = lib.platforms.unix;
+  };
+}
