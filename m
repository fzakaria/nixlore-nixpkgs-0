From: "gibbert" <gbjgms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaziPlugins.drag: init at 0-unstable-2025-08-29
Date: Thu, 05 Feb 2026 13:52:31 +0000
Message-ID: <487240.patch.353f7cdf141d@nixpkgs.nixlore.dev>
In-Reply-To: <487240@nixpkgs.nixlore.dev>
References: <487240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487240/commits/353f7cdf141d4697e080d2ca3478a79ee02d518f
X-GitHub-Login: 2gibbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestion from @uncenter

Co-authored-by: uncenter <uncenter@uncenter.dev>

Update pkgs/by-name/ya/yazi/plugins/drag/default.nix

Co-authored-by: XYenon <register@xyenon.bid>
---
 pkgs/by-name/ya/yazi/plugins/drag/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/drag/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/drag/default.nix b/pkgs/by-name/ya/yazi/plugins/drag/default.nix
new file mode 100644
index 000000000000..372dbdc125b2
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/drag/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "drag.yazi";
+  version = "0-unstable-2025-08-29";
+
+  src = fetchFromGitHub {
+    owner = "Joao-Queiroga";
+    repo = "drag.yazi";
+    rev = "27606689cb82c56a19c052a7b7935cd9b1466bab";
+    hash = "sha256-ITkZjpwWXni4tQpDhUiVvtPrEkAo6RISgCH594NgpYE=";
+  };
+
+  meta = {
+    description = "Yazi plugin to drag and drop files using ripdrag";
+    homepage = "https://github.com/Joao-Queiroga/drag.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gibbert ];
+  };
+}
