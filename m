From: "mshnwq" <mshnwq.com@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaziPlugins.dupes: init at 0-unstable-2025-10-16
Date: Fri, 17 Oct 2025 09:39:13 +0000
Message-ID: <452876.patch.66595d469ee9@nixpkgs.nixlore.dev>
In-Reply-To: <452876@nixpkgs.nixlore.dev>
References: <452876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452876/commits/66595d469ee964a75e30a08eb9abcaaab4d30a5e
X-GitHub-Login: Mshnwq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ya/yazi/plugins/dupes/default.nix | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/dupes/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/dupes/default.nix b/pkgs/by-name/ya/yazi/plugins/dupes/default.nix
new file mode 100644
index 000000000000..91d13ed09275
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/dupes/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+  jdupes,
+  bash,
+}:
+mkYaziPlugin {
+  pname = "dupes.yazi";
+  version = "0-unstable-2025-10-16";
+
+  src = fetchFromGitHub {
+    owner = "mshnwq";
+    repo = "dupes.yazi";
+    rev = "012a21e1864296503f7bb1e7297b71fe57af8994";
+    hash = "sha256-VUF7vmtnXuEsbyS0/pPTgwrDDrnMqt77eIkeQZFxoZk=";
+  };
+
+  postPatch = ''
+    substituteInPlace main.lua --replace-fail \
+      'set_state("cmdline", "jdupes")' \
+      'set_state("cmdline", "${lib.getExe jdupes}")'
+    substituteInPlace main.lua --replace-fail \
+      'set_state("shell", "bash")' \
+      'set_state("shell", "${lib.getExe bash}")'
+  '';
+
+  meta = {
+    description = "Duplicate files plugin for Yazi";
+    homepage = "https://github.com/Mshnwq/dupes.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mshnwq ];
+  };
+}
