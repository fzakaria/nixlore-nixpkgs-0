From: "guttermonk" <guttermonk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaziPlugins.recycle-bin: init at 1.0.0
Date: Thu, 28 Aug 2025 03:40:56 +0000
Message-ID: <437770.patch.9af66e93e309@nixpkgs.nixlore.dev>
In-Reply-To: <437770@nixpkgs.nixlore.dev>
References: <437770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437770/commits/9af66e93e3095bbaf1f7d1996549f1b97cdcbf59
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e0bba73a3ad1b019b9f56a5c8c86465b088c6d9e)
---
 .../ya/yazi/plugins/recycle-bin/default.nix   | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
new file mode 100644
index 000000000000..21b1d6b3a886
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "recycle-bin.yazi";
+  version = "1.0.0-unstable-2025-08-20";
+
+  src = fetchFromGitHub {
+    owner = "uhs-robert";
+    repo = "recycle-bin.yazi";
+    rev = "52f6fe08f5f42cbae56d8c46abc368560e1e2d6e";
+    hash = "sha256-krZAbL7JRRvJbT+23C6fw8Zbav+8I+bvIFAYrpeNuhw=";
+  };
+
+  meta = {
+    description = "A Recycle Bin for Yazi with browse, restore, and cleanup capabilities";
+    homepage = "https://github.com/uhs-robert/recycle-bin.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guttermonk ];
+    platforms = lib.platforms.linux;
+  };
+}
