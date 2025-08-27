From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-node: fix update script
Date: Wed, 27 Aug 2025 20:14:44 +0000
Message-ID: <437654.patch.75fe7dbb27b9@nixpkgs.nixlore.dev>
In-Reply-To: <437654@nixpkgs.nixlore.dev>
References: <437654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437654/commits/75fe7dbb27b9dc644efdeed1a7c447cfcdfc2502
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- only update to stable releases
- sort git tags to find the latest version
---
 pkgs/by-name/ra/radicle-node/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-node/update.sh b/pkgs/by-name/ra/radicle-node/update.sh
index b1a79b18da55..586dd95cc2fa 100755
--- a/pkgs/by-name/ra/radicle-node/update.sh
+++ b/pkgs/by-name/ra/radicle-node/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils gnused common-updater-scripts nix-update
+#!nix-shell -i bash -p coreutils gnugrep common-updater-scripts nix-update
 
-version=$(list-git-tags | tail -1 | sed 's|^releases/||')
+version=$(list-git-tags | grep -oP '^releases/\K\d+\.\d+\.\d+$' | sort -rV | head -1)
 nix-update --version="$version" radicle-node
