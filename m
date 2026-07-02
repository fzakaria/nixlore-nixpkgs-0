From: "Gregory Baranski" <g@gbaranski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] immich-cli: 2.7.5 -> 3.0.0
Date: Thu, 02 Jul 2026 20:28:50 +0000
Message-ID: <537930.patch.19b1904dacf5@nixpkgs.nixlore.dev>
In-Reply-To: <537930@nixpkgs.nixlore.dev>
References: <537930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537930/commits/19b1904dacf5de09f0678ad75ccedd735250e9b1
X-GitHub-Login: gbaranski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CLI moved from `cli/` to `packages/cli/` in immich 3.0.0; update the
version-consistency check path accordingly.

Co-Authored-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/im/immich-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/immich-cli/package.nix b/pkgs/by-name/im/immich-cli/package.nix
index 3c16240a6ba3..f52b961f01e1 100644
--- a/pkgs/by-name/im/immich-cli/package.nix
+++ b/pkgs/by-name/im/immich-cli/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   inherit (immich) version src pnpmDeps;
 
   postPatch = ''
-    local -r cli_version="$(jq -r .version cli/package.json)"
+    local -r cli_version="$(jq -r .version packages/cli/package.json)"
     test "$cli_version" = ${finalAttrs.version} \
       || (echo "error: update immich-cli version to $cli_version" && exit 1)
   '';
