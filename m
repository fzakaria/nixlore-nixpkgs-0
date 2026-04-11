From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaziPlugins.yafg: init at unstable-2026-01-10
Date: Sat, 11 Apr 2026 11:12:16 +0000
Message-ID: <508938.patch.b93ca56853e3@nixpkgs.nixlore.dev>
In-Reply-To: <508938@nixpkgs.nixlore.dev>
References: <508938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508938/commits/b93ca56853e3d12727e2d6bde4b061a686c9b7a3
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/yafg/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/yafg/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/yafg/default.nix b/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
new file mode 100644
index 000000000000..9caad715c4a2
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "yafg.yazi";
+  version = "0-unstable-2026-01-10";
+
+  src = fetchFromGitHub {
+    owner = "XYenon";
+    repo = "yafg.yazi";
+    rev = "dd03b133d6cd1ff92368360558da193517169f9e";
+    hash = "sha256-xTZ+6KRr85A4QpPWAE9QN1AnUVnCw/tvRvsWOmmayao=";
+  };
+
+  meta = {
+    description = "Fuzzy find and grep plugin for Yazi file manager with interactive ripgrep and fzf search";
+    homepage = "https://github.com/XYenon/yafg.yazi";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ xyenon ];
+  };
+}
