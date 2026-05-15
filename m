From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.keep-preferences: init at 0-unstable-2026-05-15
Date: Fri, 15 May 2026 10:57:25 +0000
Message-ID: <520393.patch.b7ac72d38f26@nixpkgs.nixlore.dev>
In-Reply-To: <520393@nixpkgs.nixlore.dev>
References: <520393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520393/commits/b7ac72d38f2685285999e3cfbb7b3dcb1ca7dfe2
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../yazi/plugins/keep-preferences/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix b/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
new file mode 100644
index 000000000000..7863a75453fc
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/keep-preferences/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "keep-preferences.yazi";
+  version = "0-unstable-2026-05-15";
+
+  src = fetchFromGitHub {
+    owner = "XYenon";
+    repo = "keep-preferences.yazi";
+    rev = "f6656322e059df2384b1e3b37461e362438879f9";
+    hash = "sha256-eRlF78sixUVHWuYFml65xY7W0rKGDholqpggUuatd1c=";
+  };
+
+  meta = {
+    description = "Keep Yazi manager preferences per tab and per directory";
+    homepage = "https://github.com/XYenon/keep-preferences.yazi";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ xyenon ];
+  };
+}
