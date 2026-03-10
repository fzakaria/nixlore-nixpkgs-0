From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrpa-scan: init at 0.6.0-unstable-2026-02-18
Date: Tue, 10 Mar 2026 09:38:01 +0000
Message-ID: <498493.patch.33970cb37984@nixpkgs.nixlore.dev>
In-Reply-To: <498493@nixpkgs.nixlore.dev>
References: <498493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498493/commits/33970cb3798478cfe32cdbebb41b9811655c78a5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bluetooth Low Energy (BLE) scanner

https://github.com/HackingDave/btrpa-scan
---
 pkgs/by-name/bt/btrpa-scan/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/bt/btrpa-scan/package.nix

diff --git a/pkgs/by-name/bt/btrpa-scan/package.nix b/pkgs/by-name/bt/btrpa-scan/package.nix
new file mode 100644
index 000000000000..20c6657fcfca
--- /dev/null
+++ b/pkgs/by-name/bt/btrpa-scan/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "btrpa-scan";
+  version = "0.6.0-unstable-2026-02-18";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "HackingDave";
+    repo = "btrpa-scan";
+    rev = "aa286d8d7a5ff11926f1b9f064ec9e00eeeeb5a6";
+    hash = "sha256-Q0+seEDvBQ2s+f8djM71JV84yzODe+gBEZZV1UTKKGg=";
+  };
+
+  build-system = with python3.pkgs; [ hatchling ];
+
+  dependencies = with python3.pkgs; [
+    bleak
+    cryptography
+    flask
+    flask-socketio
+  ];
+
+  pythonImportsCheck = [ "btrpa_scan" ];
+
+  meta = {
+    description = "Bluetooth Low Energy (BLE) scanner";
+    homepage = "https://github.com/HackingDave/btrpa-scan";
+    changelog = "https://github.com/HackingDave/btrpa-scan/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "btrpa-scan";
+  };
+})
