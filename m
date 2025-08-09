From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Sat, 09 Aug 2025 18:21:56 +0000
Message-ID: <432318.patch.2c40a3091b1e@nixpkgs.nixlore.dev>
In-Reply-To: <432318@nixpkgs.nixlore.dev>
References: <432318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432318/commits/2c40a3091b1e2c1ceae3396142ea68274675691b
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Dom Rodriguez <shymega@shymega.org.uk>
---
 pkgs/by-name/mt/mtkclient/package.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/mt/mtkclient/package.nix

diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
new file mode 100644
index 000000000000..8424253da942
--- /dev/null
+++ b/pkgs/by-name/mt/mtkclient/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "mtkclient";
+  version = "2.0.1-unstable-2025-09-26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bkerler";
+    repo = "mtkclient";
+    rev = "399b3a1c25e73ddf4951f12efd20f7254ee04a39";
+    hash = "sha256-XNPYeVhp5P+zQdumS9IzlUd5+WebL56qcgs10WS2/LY=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    colorama
+    fusepy
+    pycryptodome
+    pycryptodomex
+    pyserial
+    pyside6
+    pyusb
+    shiboken6
+  ];
+
+  pythonImportsCheck = [ "mtkclient" ];
+
+  # Note: No need to install mtkclient udev rules, 50-android.rules is covered by
+  #       systemd 258 or newer and 51-edl.rules only applies to Qualcomm (i.e. not MTK).
+
+  meta = {
+    description = "MTK reverse engineering and flash tool";
+    homepage = "https://github.com/bkerler/mtkclient";
+    mainProgram = "mtk";
+    license = lib.licenses.gpl3;
+    sourceProvenance = with lib.sourceTypes; [
+      # loaders, preloaders and exploit payloads
+      binaryFirmware
+      # everything else
+      fromSource
+    ];
+    maintainers = [ lib.maintainers.timschumi ];
+  };
+}
