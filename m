From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pnpm: disable manage-package-manager-versions outside of any possible workspace
Date: Wed, 29 Oct 2025 22:02:21 +0000
Message-ID: <456830.patch.1690739d5dcd@nixpkgs.nixlore.dev>
In-Reply-To: <456830@nixpkgs.nixlore.dev>
References: <456830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456830/commits/1690739d5dcdebb334d99ffc1b3d6e096ea77d14
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assumption that `..` is not a pnpm workspace is only true, for
projects that don't have nested workspaces.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/tools/pnpm/fetch-deps/default.nix         | 2 +-
 pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/fetch-deps/default.nix b/pkgs/development/tools/pnpm/fetch-deps/default.nix
index 91eb685f0671..a9050cb632c8 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/default.nix
+++ b/pkgs/development/tools/pnpm/fetch-deps/default.nix
@@ -89,7 +89,7 @@ in
 
             # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
             # any pnpm command would fail in that directory, the following disables this
-            pushd ..
+            pushd /
             pnpm config set manage-package-manager-versions false
             popd
 
diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
index fbeebc8dff94..36b0a6efaa0b 100644
--- a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
+++ b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
@@ -32,7 +32,8 @@ pnpmConfigHook() {
 
     # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
     # any pnpm command would fail in that directory, the following disables this
-    pushd ..
+    # We are assuming that / does not contain a pnpm workspace
+    pushd /
     pnpm config set manage-package-manager-versions false
     popd
 
