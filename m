From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchPnpmDeps: use append-only reporter
Date: Thu, 20 Aug 2026 17:37:21 +0000
Message-ID: <554756.patch.ee5342360453@nixpkgs.nixlore.dev>
In-Reply-To: <554756@nixpkgs.nixlore.dev>
References: <554756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554756/commits/ee53423604531f123db64130ad0f45648c84e32d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See parent commit for details

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index fc1bafcb1b0c..7d06e4074207 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -129,6 +129,7 @@ in
             fi
             popd
 
+            pnpm config set reporter append-only
             pnpm config set store-dir $storePath
 
             # Run any additional pnpm configuration commands that users provide.
