From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] steelix: use Helix's update script
Date: Fri, 10 Jul 2026 08:49:32 +0000
Message-ID: <540253.patch.b551a3bb3b50@nixpkgs.nixlore.dev>
In-Reply-To: <540253@nixpkgs.nixlore.dev>
References: <540253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540253/commits/b551a3bb3b501d1d52976ed4c1a49ed341f914da
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 5 ++++-
 pkgs/by-name/st/steelix/update.sh   | 9 ---------
 2 files changed, 4 insertions(+), 10 deletions(-)
 delete mode 100755 pkgs/by-name/st/steelix/update.sh

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 3c939e4f01b5..23bdb77dee3f 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -74,7 +74,10 @@ in
       };
 
       passthru = previousAttrs.passthru // {
-        updateScript = ./update.sh;
+        updateScript = [
+          previousAttrs.passthru.updateSh
+          "steelix"
+        ];
         unwrapped = steelix-unwrapped;
       };
     }
diff --git a/pkgs/by-name/st/steelix/update.sh b/pkgs/by-name/st/steelix/update.sh
deleted file mode 100755
index fe5bbef15cd9..000000000000
--- a/pkgs/by-name/st/steelix/update.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix-update
-
-set -euo pipefail
-
-echo "Updating steelix source to the latest commit from steel-event-system branch..."
-nix-update steelix --version=branch=steel-event-system
-
-echo "Done!"
