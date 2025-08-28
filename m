From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] radicle-node: add updateScript
Date: Thu, 28 Aug 2025 05:04:01 +0000
Message-ID: <437784.patch.f745d6e1fd13@nixpkgs.nixlore.dev>
In-Reply-To: <437784@nixpkgs.nixlore.dev>
References: <437784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437784/commits/f745d6e1fd1369d5aaacea9c023b8132688b8b2e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f62d854f851f72be6f845d01544574cd48b589f)
---
 pkgs/by-name/ra/radicle-node/package.nix | 1 +
 pkgs/by-name/ra/radicle-node/update.sh   | 5 +++++
 2 files changed, 6 insertions(+)
 create mode 100755 pkgs/by-name/ra/radicle-node/update.sh

diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
index d0ceb0c3f885..26ec78f79c5d 100644
--- a/pkgs/by-name/ra/radicle-node/package.nix
+++ b/pkgs/by-name/ra/radicle-node/package.nix
@@ -105,6 +105,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
