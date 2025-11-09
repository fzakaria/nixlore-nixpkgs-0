From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.bookmarks: init at 0.2.5-unstable-2025-07-09
Date: Sun, 09 Nov 2025 07:35:38 +0000
Message-ID: <459990.patch.ce24f7358585@nixpkgs.nixlore.dev>
In-Reply-To: <459990@nixpkgs.nixlore.dev>
References: <459990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459990/commits/ce24f735858513b63840b3bab216ee1e4ec76773
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/bookmarks/default.nix     | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/bookmarks/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/bookmarks/default.nix b/pkgs/by-name/ya/yazi/plugins/bookmarks/default.nix
new file mode 100644
index 000000000000..bb97c06b595e
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/bookmarks/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "bookmarks.yazi";
+  version = "0.2.5-unstable-2025-07-09";
+
+  src = fetchFromGitHub {
+    owner = "dedukun";
+    repo = "bookmarks.yazi";
+    rev = "9ef1254d8afe88aba21cd56a186f4485dd532ab8";
+    hash = "sha256-GQFBRB2aQqmmuKZ0BpcCAC4r0JFKqIANZNhUC98SlwY=";
+  };
+
+  meta = {
+    description = "Yazi plugin that adds the basic functionality of vi-like marks";
+    homepage = "https://github.com/dedukun/bookmarks.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eljamm ];
+  };
+}
