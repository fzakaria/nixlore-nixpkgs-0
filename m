From: "Romain Delhommais" <romain@delhommais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wealthfolio-server: add updateScript
Date: Fri, 02 Oct 2026 10:11:42 +0000
Message-ID: <569389.patch.3894b553b047@nixpkgs.nixlore.dev>
In-Reply-To: <569389@nixpkgs.nixlore.dev>
References: <569389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569389/commits/3894b553b04789754222168d72eabe8e428e560c
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wealthfolio-server/package.nix | 5 +++++
 pkgs/by-name/we/wealthfolio-server/update.sh   | 6 ++++++
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/we/wealthfolio-server/update.sh

diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
index 406c0cc7f896..a0f94eb7ecab 100644
--- a/pkgs/by-name/we/wealthfolio-server/package.nix
+++ b/pkgs/by-name/we/wealthfolio-server/package.nix
@@ -78,6 +78,11 @@ rustPlatform.buildRustPackage (
         --set WF_STATIC_DIR "$out/share/wealthfolio/dist"
     '';
 
+    passthru = {
+      inherit frontend;
+      updateScript = ./update.sh;
+    };
+
     meta = {
       description = "Self-hosted web app for Wealthfolio";
       homepage = "https://wealthfolio.app/";
diff --git a/pkgs/by-name/we/wealthfolio-server/update.sh b/pkgs/by-name/we/wealthfolio-server/update.sh
new file mode 100644
index 000000000000..c3916f8f8012
--- /dev/null
+++ b/pkgs/by-name/we/wealthfolio-server/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash
+#!nix-shell -p nix-update
+
+nix-update wealthfolio-server
+nix-update --version=skip wealthfolio-server.frontend
