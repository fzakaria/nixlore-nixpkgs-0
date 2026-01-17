From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.jjui: init at 0-unstable-2026-01-17
Date: Sat, 17 Jan 2026 12:19:45 +0000
Message-ID: <481008.patch.f4aaf9b4e420@nixpkgs.nixlore.dev>
In-Reply-To: <481008@nixpkgs.nixlore.dev>
References: <481008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481008/commits/f4aaf9b4e420a3702b442f5e21db4c06cc738e78
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/jjui/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/jjui/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/jjui/default.nix b/pkgs/by-name/ya/yazi/plugins/jjui/default.nix
new file mode 100644
index 000000000000..656f58bc808a
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/jjui/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "jjui.yazi";
+  version = "0-unstable-2026-01-17";
+
+  src = fetchFromGitHub {
+    owner = "Adda0";
+    repo = "jjui.yazi";
+    rev = "a41b2e17a4d256bc06868079efb375716e07cd28";
+    hash = "sha256-r2XWSu0voQmQj6jI2Jh17FiNwbvQcEwM6LNDqX7qCOQ=";
+  };
+
+  meta = {
+    description = "jjui plugin for yazi";
+    homepage = "https://github.com/Adda0/jjui.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ adda ];
+  };
+}
