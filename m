From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] podman-desktop: disable pnpm auto-bump in update script
Date: Sun, 31 May 2026 05:50:21 +0000
Message-ID: <526224.patch.edee2fce1d44@nixpkgs.nixlore.dev>
In-Reply-To: <526224@nixpkgs.nixlore.dev>
References: <526224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526224/commits/edee2fce1d44ddfdbc78337243b96254eb3405f6
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm is pinned to a minor release (pnpm_10_29_2). The updater extracted
only the major version and wrote pnpm_10, which does not exist in nixpkgs
and breaks the build. Comment out the pnpm bump until a compatible newer
minor release is available in nixpkgs.

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/po/podman-desktop/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 220cbce12511..e2006d05e819 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -51,11 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
 
         new_node_major="$(get_major_version '.engines.node')"
         new_electron_major="$(get_major_version '.devDependencies.electron')"
-        new_pnpm_major="$(get_major_version '.packageManager')"
 
         sed -i -E "s/nodejs_[0-9]+/nodejs_$new_node_major/g" "$PKG_FILE"
         sed -i -E "s/electron_[0-9]+/electron_$new_electron_major/g" "$PKG_FILE"
-        sed -i -E "s/pnpm_[0-9]+/pnpm_$new_pnpm_major/g" "$PKG_FILE"
       '';
     }))
     (nix-update-script {
