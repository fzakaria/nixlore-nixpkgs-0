From: "Ilosariph" <71074737+Ilosariph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaziPlugins.sshfs: init at 2.0.0-unstable-2026-04-15
Date: Wed, 15 Apr 2026 21:27:12 +0000
Message-ID: <510422.patch.24fc869d84da@nixpkgs.nixlore.dev>
In-Reply-To: <510422@nixpkgs.nixlore.dev>
References: <510422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510422/commits/24fc869d84da83156a2faf1fe05245abd9a57f3a
X-GitHub-Login: Ilosariph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ya/yazi/plugins/sshfs/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/sshfs/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix b/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
new file mode 100644
index 000000000000..afd6833bd08c
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/sshfs/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "sshfs.yazi";
+  version = "2.0.0-unstable-2026-04-15";
+
+  src = fetchFromGitHub {
+    owner = "uhs-robert";
+    repo = "sshfs.yazi";
+    rev = "7ba17a8c8498fca9f0a9c437704e74b56d96ed96";
+    hash = "sha256-TS3/xl8jbbCoF1LzPYvmG9BRqvlzPg4EZRErlL7S2/M=";
+  };
+
+  meta = {
+    description = "Minimal SSHFS integration for the Yazi terminal file‑manager";
+    homepage = "https://github.com/uhs-robert/sshfs.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ilosariph ];
+  };
+}
