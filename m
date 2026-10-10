From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchPnpmDeps: fetch all deps on pnpm 12.7+
Date: Sat, 10 Oct 2026 09:43:56 +0000
Message-ID: <572432.patch.444d49912fa5@nixpkgs.nixlore.dev>
In-Reply-To: <572432@nixpkgs.nixlore.dev>
References: <572432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572432/commits/444d49912fa5d7309b896122e30c50dbfc81cffd
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

12.7 introduced a breaking change for us where optional
(platform-specific) deps are now skipped even if --force is passed. To
restore the previous behavior, we need to set forceIgnoresPlatform

See https://pnpm.io/blog/releases/12.7#--force-keeps-skipping-foreign-optional-dependencies

Additionally this was backported to 11.28.0 which is explained here:
https://pnpm.io/blog/releases/11.28#forceignoresplatform

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 8b03ce07d61627b8ddc201cb50d9d13adcc5f77a)
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index eae7a575928e..4b441785c4f8 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -131,6 +131,8 @@ in
                 export pnpm_config_side_effects_cache=false
 
                 export pnpm_config_update_notifier=false
+
+                export pnpm_config_force_ignores_platform=true
               else
                 pnpm config set manage-package-manager-versions false
                 pnpm config set side-effects-cache false
