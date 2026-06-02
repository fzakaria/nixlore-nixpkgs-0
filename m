From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.easyjump: init at 2.0.0
Date: Tue, 02 Jun 2026 20:34:01 +0000
Message-ID: <527285.patch.42f976700d06@nixpkgs.nixlore.dev>
In-Reply-To: <527285@nixpkgs.nixlore.dev>
References: <527285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527285/commits/42f976700d06612ba5ee3d48ec5511a654006fb5
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/easyjump/default.nix      | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/easyjump/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix b/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix
new file mode 100644
index 000000000000..02bc1d5822e6
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/easyjump/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+
+mkYaziPlugin {
+  pname = "easyjump.yazi";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "mikavilpas";
+    repo = "easyjump.yazi";
+    rev = "7c4056ec691c4da9c16dc98802366782e5e012a5";
+    hash = "sha256-uJRxk7kF0qn6WSP/2WhNnQK3kvsaUJfAozOGweSXiDA=";
+  };
+
+  sourceRoot = "source/easyjump.yazi";
+
+  meta = {
+    description = "Yazi plugin for quickly jumping to the visible files";
+    homepage = "https://github.com/mikavilpas/easyjump.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      philocalyst
+    ];
+  };
+}
