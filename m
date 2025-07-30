From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm.configHook: prevent hard linking on file systems without clone support
Date: Wed, 30 Jul 2025 16:03:46 +0000
Message-ID: <429637.patch.4e55890f2809@nixpkgs.nixlore.dev>
In-Reply-To: <429637@nixpkgs.nixlore.dev>
References: <429637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429637/commits/4e55890f2809a9e9d6a93fcc86ee5aaf0b02659f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #426636

(cherry picked from commit 3427c6a68870738fc6d0f0c9da7a69c4e79e0e1f)
---
 pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
index a9fc3050435b..fc0103bbe8f1 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
+++ b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
@@ -36,6 +36,10 @@ pnpmConfigHook() {
 
     pnpm config set store-dir "$STORE_PATH"
 
+    # Prevent hard linking on file systems without clone support.
+    # See: https://pnpm.io/settings#packageimportmethod
+    pnpm config set package-import-method clone-or-copy
+
     if [[ -n "$pnpmWorkspace" ]]; then
         echo "'pnpmWorkspace' is deprecated, please migrate to 'pnpmWorkspaces'."
         exit 2
