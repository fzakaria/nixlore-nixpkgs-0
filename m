From: "nemeott" <123220311+nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.convert: init at 0-unstable-2026-04-22
Date: Tue, 28 Apr 2026 02:55:36 +0000
Message-ID: <514297.patch.0953c20d441e@nixpkgs.nixlore.dev>
In-Reply-To: <514297@nixpkgs.nixlore.dev>
References: <514297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514297/commits/0953c20d441e608617b9931d9b25413d27f59d77
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/convert/default.nix       | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/convert/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/convert/default.nix b/pkgs/by-name/ya/yazi/plugins/convert/default.nix
new file mode 100644
index 000000000000..c2413c30a459
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/convert/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "convert.yazi";
+  version = "0-unstable-2026-04-22";
+
+  src = fetchFromGitHub {
+    owner = "atareao";
+    repo = "convert.yazi";
+    rev = "ce060d9d17e4466d7956213d68a7a74d24ecfdc5";
+    hash = "sha256-kCXjwtcOQZbE+S9PgJrBmlzBcdprSGtfiS2Flxe2olw=";
+  };
+
+  meta = {
+    description = "Convert between image formats using ImageMagick";
+    homepage = "https://github.com/atareao/convert.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nemeott ];
+  };
+}
