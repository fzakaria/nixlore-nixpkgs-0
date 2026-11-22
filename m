From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/30] fishnet: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:36 +0000
Message-ID: <591897.patch.d7eb976c0c91@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/d7eb976c0c91878513094362acbce214d0e17a40
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/fi/fishnet/update.bash | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/fishnet/update.bash b/pkgs/by-name/fi/fishnet/update.bash
index b8890a0d4887..58bfbe1efaf0 100644
--- a/pkgs/by-name/fi/fishnet/update.bash
+++ b/pkgs/by-name/fi/fishnet/update.bash
@@ -29,4 +29,4 @@ echo "$pkg_body" >"$PKG_FILE"
 update-source-version "$PNAME" "$new_version" --ignore-same-version --print-changes
 
 # Update cargoHash
-nix-update --version=skip "$PNAME"
+nix-update --version=skip --no-src "$PNAME"
