From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/30] systemd-lsp: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:53 +0000
Message-ID: <591897.patch.f1b8a9ce0d93@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/f1b8a9ce0d93df2e1deb27341366b13fe75f46c0
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/sy/systemd-lsp/update.bash | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/systemd-lsp/update.bash b/pkgs/by-name/sy/systemd-lsp/update.bash
index 71bb3bba58cf..22d32fc84473 100644
--- a/pkgs/by-name/sy/systemd-lsp/update.bash
+++ b/pkgs/by-name/sy/systemd-lsp/update.bash
@@ -8,4 +8,4 @@ new_crate_ver="$(yq '.package.version' "$new_src/Cargo.toml")"
 update-source-version "$UPDATE_NIX_PNAME" "$new_crate_ver" --version-key=crateVersion --ignore-same-version --ignore-same-hash
 
 # Update cargoHash
-nix-update --version=skip "$UPDATE_NIX_PNAME"
+nix-update --version=skip --no-src "$UPDATE_NIX_PNAME"
