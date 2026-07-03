From: "Saad Nadeem" <saadndm.sn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.zoom: init at 0-unstable-2026-06-20
Date: Fri, 03 Jul 2026 01:49:59 +0000
Message-ID: <538002.patch.92976f467219@nixpkgs.nixlore.dev>
In-Reply-To: <538002@nixpkgs.nixlore.dev>
References: <538002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538002/commits/92976f467219d225816d836a365d533c6979de3a
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/zoom/default.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/zoom/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/zoom/default.nix b/pkgs/by-name/ya/yazi/plugins/zoom/default.nix
new file mode 100644
index 000000000000..30ff808e934d
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/zoom/default.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "zoom.yazi";
+  version = "0-unstable-2026-06-20";
+
+  src = fetchFromGitHub {
+    owner = "yazi-rs";
+    repo = "plugins";
+    rev = "38efe09c270162f1b0dfb6020e021a5b64bdc735";
+    hash = "sha256-rgelX8Aj6iPYzk3NZN5NLMiJ/dQKJD2BKXsrK6xXdkc=";
+  };
+
+  meta = {
+    description = "Enlarge or shrink the preview image of a file, which is useful for magnifying small files for viewing";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ saadndm ];
+  };
+}
