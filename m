From: "Anninzy" <143312793+Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.omni-trash: init at 0-unstable-2026-06-10
Date: Sat, 13 Jun 2026 13:49:46 +0000
Message-ID: <531380.patch.14e5d9588e57@nixpkgs.nixlore.dev>
In-Reply-To: <531380@nixpkgs.nixlore.dev>
References: <531380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531380/commits/14e5d9588e575f3e0d90742d44073876afdcf34f
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/omni-trash/default.nix    | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/omni-trash/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/omni-trash/default.nix b/pkgs/by-name/ya/yazi/plugins/omni-trash/default.nix
new file mode 100644
index 000000000000..8857307ff8bd
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/omni-trash/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "omni-trash.yazi";
+  version = "0-unstable-2026-06-10";
+
+  src = fetchFromGitHub {
+    owner = "goon";
+    repo = "omni-trash.yazi";
+    rev = "3c2a9923673e0552a093afc4122473df1d427a93";
+    hash = "sha256-heqqEWzJCoNt3CIJAEaWfqUX4J9BfVEw3OsU7Xjc17M=";
+  };
+
+  meta = {
+    description = "Yazi plugin to manage your trash across all drives from a single, unified interface, powered by trash-cli";
+    homepage = "https://github.com/goon/omni-trash.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anninzy ];
+  };
+}
