From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins: init split-tabs
Date: Fri, 10 Apr 2026 20:17:11 +0000
Message-ID: <508742.patch.65e12b960f55@nixpkgs.nixlore.dev>
In-Reply-To: <508742@nixpkgs.nixlore.dev>
References: <508742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508742/commits/65e12b960f55a16c1121d77cb00d01f077bfe560
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update default.nix

Co-authored-by: XYenon <register@xyenon.bid>

Update default.nix

Co-authored-by: XYenon <register@xyenon.bid>
---
 .../ya/yazi/plugins/split-tabs/default.nix    | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix b/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
new file mode 100644
index 000000000000..1990aa5722c7
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/split-tabs/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+
+mkYaziPlugin {
+  pname = "split-tabs.yazi";
+  version = "0-unstable-2026-04-09";
+
+  src = fetchFromGitHub {
+    owner = "terrakok";
+    repo = "split-tabs.yazi";
+    rev = "3f297277ed79cef5d22ea19883ce4d22e40c45a8";
+    hash = "sha256-exa9I5GaF5T2dBnKIcB1gSdtdp2QlzbHv2J9FGxfpBM=";
+  };
+
+  meta = {
+    description = "Yazi plugin that provides a dual-pane view by splitting the screen between two tabs";
+    homepage = "https://github.com/terrakok/split-tabs.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ philocalyst ];
+  };
+}
