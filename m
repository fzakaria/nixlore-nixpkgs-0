From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fetchPnpmDeps: use writableTmpDirAsHomeHook
Date: Mon, 30 Mar 2026 20:58:11 +0000
Message-ID: <505103.patch.359a8ab763cc@nixpkgs.nixlore.dev>
In-Reply-To: <505103@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103/commits/359a8ab763cc68c1c7d44daa39ce707285a636e6
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 80b637b57ddf..bba11ef60560 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -87,6 +87,7 @@ in
               moreutils
               pnpm # from args
               pnpm-fixup-state-db'
+              writableTmpDirAsHomeHook
               yq
               zstd
             ]
@@ -104,8 +105,6 @@ in
                 exit 1
               fi
 
-              export HOME=$(mktemp -d)
-
               # For fetcherVersion < 3, the pnpm store files are placed directly into $out.
               # For fetcherVersion >= 3, it is bundled into a compressed tarball within $out,
               # without distributing the uncompressed store files.
