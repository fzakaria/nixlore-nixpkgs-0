From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/30] eigenwallet: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:35 +0000
Message-ID: <591897.patch.1d2b5ea3bb11@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/1d2b5ea3bb11d2b43fadc2cc37c75f69ecea9438
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ei/eigenwallet/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ei/eigenwallet/update.sh b/pkgs/by-name/ei/eigenwallet/update.sh
index 5d3010a50296..8cbb2ebe3dba 100755
--- a/pkgs/by-name/ei/eigenwallet/update.sh
+++ b/pkgs/by-name/ei/eigenwallet/update.sh
@@ -51,4 +51,4 @@ CARGO_HOME="$work/cargo-home" cargo metadata --format-version 1 > /dev/null
 git diff > "$pkgDir/use-system-ca-store.patch"
 
 cd "$nixpkgs"
-nix-update "$attr" --version skip --subpackage yarnOfflineCache
+nix-update "$attr" --version skip --no-src --subpackage yarnOfflineCache
