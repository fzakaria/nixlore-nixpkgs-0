From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yaziPlugins.clipboard: init at unstable-2026-02-10
Date: Sat, 11 Apr 2026 11:12:15 +0000
Message-ID: <508938.patch.320f875ac2aa@nixpkgs.nixlore.dev>
In-Reply-To: <508938@nixpkgs.nixlore.dev>
References: <508938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508938/commits/320f875ac2aae2f293c13046e418d651c24e9082
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/clipboard/default.nix     | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/clipboard/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
new file mode 100644
index 000000000000..eb7b05160709
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/clipboard/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "clipboard.yazi";
+  version = "0-unstable-2026-02-10";
+
+  src = fetchFromGitHub {
+    owner = "XYenon";
+    repo = "clipboard.yazi";
+    rev = "3b9681091b783d6bc5d07172afd6159060a7db63";
+    hash = "sha256-8p2RC8F8JH1K36HebJM58stHX+lFLD+KYQxfdJm06y0=";
+  };
+
+  meta = {
+    description = "Clipboard sync plugin for Yazi that copies yanked file paths to the system clipboard";
+    homepage = "https://github.com/XYenon/clipboard.yazi";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ xyenon ];
+  };
+}
