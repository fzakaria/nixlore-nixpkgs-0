From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pnpm-config-hook: use append-only reporter
Date: Thu, 20 Aug 2026 17:37:20 +0000
Message-ID: <554756.patch.822ca275c9d5@nixpkgs.nixlore.dev>
In-Reply-To: <554756@nixpkgs.nixlore.dev>
References: <554756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554756/commits/822ca275c9d5347b342dc3c0362f1d97ec62d918
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes log output nicer for Nix builds.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
index 4a44775ab7b8..47c5221919ad 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
@@ -64,6 +64,7 @@ pnpmConfigHook() {
       rm "$STORE_PATH/v11/index.db.sql"
     fi
 
+    pnpm config set reporter append-only
     pnpm config set store-dir "$STORE_PATH"
 
     # Prevent hard linking on file systems without clone support.
