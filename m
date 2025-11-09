From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.compress: init at 0.5.0-unstable-2025-08-15
Date: Sun, 09 Nov 2025 07:36:07 +0000
Message-ID: <459991.patch.fca1a39d24c5@nixpkgs.nixlore.dev>
In-Reply-To: <459991@nixpkgs.nixlore.dev>
References: <459991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459991/commits/fca1a39d24c5ce505cee33e7e98d44e45d9284f1
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/compress/default.nix      | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/compress/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/compress/default.nix b/pkgs/by-name/ya/yazi/plugins/compress/default.nix
new file mode 100644
index 000000000000..137c33a13201
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/compress/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "compress.yazi";
+  version = "0.5.0-unstable-2025-08-15";
+
+  src = fetchFromGitHub {
+    owner = "KKV9";
+    repo = "compress.yazi";
+    rev = "c2646395394f22b6c40bff64dc4c8c922d210570";
+    hash = "sha256-qAuMD4YojLfVaywurk5uHLywRRF77U2F7ql+gR8B/lo=";
+  };
+
+  meta = {
+    description = "Yazi plugin that compresses selected files to an archive";
+    homepage = "https://github.com/KKV9/compress.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ eljamm ];
+  };
+}
