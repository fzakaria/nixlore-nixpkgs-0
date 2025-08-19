From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] radicle-node: add updateScript
Date: Tue, 19 Aug 2025 19:17:04 +0000
Message-ID: <435071.patch.3f62d854f851@nixpkgs.nixlore.dev>
In-Reply-To: <435071@nixpkgs.nixlore.dev>
References: <435071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435071/commits/3f62d854f851f72be6f845d01544574cd48b589f
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-node/package.nix | 1 +
 pkgs/by-name/ra/radicle-node/update.sh   | 5 +++++
 2 files changed, 6 insertions(+)
 create mode 100755 pkgs/by-name/ra/radicle-node/update.sh

diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index 7e4138e972bc..e3ec0cc68bfc 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -104,6 +104,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     done
   '';
 
+  passthru.updateScript = ./update.sh;
   passthru.tests =
     let
       package = radicle-node;
diff --git a/pkgs/by-name/ra/radicle-node/update.sh b/pkgs/by-name/ra/radicle-node/update.sh
new file mode 100755
index 000000000000..b1a79b18da55
--- /dev/null
+++ b/pkgs/by-name/ra/radicle-node/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p coreutils gnused common-updater-scripts nix-update
+
+version=$(list-git-tags | tail -1 | sed 's|^releases/||')
+nix-update --version="$version" radicle-node
