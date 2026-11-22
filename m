From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/30] umple-lsp: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:56 +0000
Message-ID: <591897.patch.34917a47a452@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/34917a47a4522a5a1ef2b9260bb222343f2a7d52
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/um/umple-lsp/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/um/umple-lsp/update.sh b/pkgs/by-name/um/umple-lsp/update.sh
index 1da1dbd324c3..ec50d4a30999 100755
--- a/pkgs/by-name/um/umple-lsp/update.sh
+++ b/pkgs/by-name/um/umple-lsp/update.sh
@@ -30,4 +30,4 @@ echo "Updating to $latestVersion"
 
 # Update source version and use nix-update to handle the rest
 update-source-version umple-lsp "$latestVersion" --rev="$revision"
-nix-update umple-lsp --version=skip --generate-lockfile
+nix-update umple-lsp --version=skip --no-src --generate-lockfile
