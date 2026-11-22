From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/30] ironcalc: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:37 +0000
Message-ID: <591897.patch.d7fd5bdffb50@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/d7fd5bdffb50d8dc79c9fee534419fb0dec1b1d6
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ir/ironcalc/update.sh | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ir/ironcalc/update.sh b/pkgs/by-name/ir/ironcalc/update.sh
index 07f2df117a12..c4371a103c90 100755
--- a/pkgs/by-name/ir/ironcalc/update.sh
+++ b/pkgs/by-name/ir/ironcalc/update.sh
@@ -31,8 +31,8 @@ update-source-version ironcalc "$new_version"
 
 echo "Updating hashes..."
 
-nix-update ironcalc.tools --version=skip
-nix-update ironcalc.server --version=skip
-nix-update ironcalc.workbook --version=skip
-nix-update ironcalc.frontend --version=skip
-nix-update ironcalc.nodejs --version=skip
+nix-update ironcalc.tools --version=skip --no-src
+nix-update ironcalc.server --version=skip --no-src
+nix-update ironcalc.workbook --version=skip --no-src
+nix-update ironcalc.frontend --version=skip --no-src
+nix-update ironcalc.nodejs --version=skip --no-src
