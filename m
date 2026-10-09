From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchPnpmDeps: fetch all deps on pnpm 12.7+
Date: Fri, 09 Oct 2026 18:00:42 +0000
Message-ID: <572207.patch.8b03ce07d616@nixpkgs.nixlore.dev>
In-Reply-To: <572207@nixpkgs.nixlore.dev>
References: <572207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572207/commits/8b03ce07d61627b8ddc201cb50d9d13adcc5f77a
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
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index cc48f2b57e5f..84098fa4c65d 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -123,6 +123,8 @@ in
               export pnpm_config_side_effects_cache=false
 
               export pnpm_config_update_notifier=false
+
+              export pnpm_config_force_ignores_platform=true
             else
               pnpm config set manage-package-manager-versions false
               pnpm config set side-effects-cache false
