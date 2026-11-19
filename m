From: "Gerardo Doro" <gerrydoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] opengym: add update.sh and fix module alphabetical order
Date: Thu, 19 Nov 2026 23:37:57 +0000
Message-ID: <590663.patch.de567851259f@nixpkgs.nixlore.dev>
In-Reply-To: <590663@nixpkgs.nixlore.dev>
References: <590663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590663/commits/de567851259f82b208d848619b9a681fdb8f2177
X-GitHub-Login: gerrydoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add update.sh script for nix-update compatibility
- Fix alphabetical ordering in module-list.nix (opengym before openvscode-server)

Co-Authored-By: OpenCode (Nemotron 3 Ultra) <noreply@opencode.ai>
---
 nixos/modules/module-list.nix     | 2 +-
 pkgs/by-name/op/opengym/update.sh | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/op/opengym/update.sh

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f788dcb55a35..b9a76b26984e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1836,9 +1836,9 @@
   ./services/web-apps/onlyoffice.nix
   ./services/web-apps/open-web-calendar.nix
   ./services/web-apps/opencloud.nix
+  ./services/web-apps/opengym.nix
   ./services/web-apps/openvscode-server.nix
   ./services/web-apps/openwebrx.nix
-  ./services/web-apps/opengym.nix
   ./services/web-apps/outline.nix
   ./services/web-apps/pairdrop.nix
   ./services/web-apps/papra.nix
diff --git a/pkgs/by-name/op/opengym/update.sh b/pkgs/by-name/op/opengym/update.sh
new file mode 100644
index 000000000000..8d5386d0f19b
--- /dev/null
+++ b/pkgs/by-name/op/opengym/update.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash
+#!nix-shell -p nix-update
+
+# update the main package
+nix-update opengym
+
+# update the frontend hash
+nix-update --version skip opengym.frontend
