From: "Anninzy" <143312793+Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.gvfs: init at 0-unstable-2026-02-16
Date: Mon, 02 Mar 2026 19:55:00 +0000
Message-ID: <495929.patch.7b01a5fea1bc@nixpkgs.nixlore.dev>
In-Reply-To: <495929@nixpkgs.nixlore.dev>
References: <495929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495929/commits/7b01a5fea1bc2b97da07839373e3c7bb5d327f0d
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/gvfs/default.nix | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/gvfs/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
new file mode 100644
index 000000000000..61e834d0a38a
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "gvfs.yazi";
+  version = "0-unstable-2026-02-16";
+
+  src = fetchFromGitHub {
+    owner = "boydaihungst";
+    repo = "gvfs.yazi";
+    rev = "9d64595cd5ba669dda27d41a936e748a795e949a";
+    hash = "sha256-KXx0SDcksaA7cM7UonUGVtm1JJEyC1lGja3R+fsHxtY=";
+  };
+
+  meta = {
+    description = "Transparently mount and unmount devices or remote storage in read and write mode";
+    homepage = "https://github.com/boydaihungst/gvfs.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anninzy ];
+    platforms = lib.platforms.linux;
+  };
+}
