From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: enable strictDeps, structuredAttrs for goModules
Date: Sat, 22 Aug 2026 04:56:54 +0000
Message-ID: <555294.patch.beae1d1b6836@nixpkgs.nixlore.dev>
In-Reply-To: <555294@nixpkgs.nixlore.dev>
References: <555294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555294/commits/beae1d1b683692b0985e0f9d41ae36767336d471
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add release notes for 26.11

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 doc/release-notes/rl-2611.section.md | 2 ++
 pkgs/build-support/go/module.nix     | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ec8f3ac259d3..ba2260502217 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -118,6 +118,8 @@
 
 - `xray` The `allowInsecure` option is no longer supported.
 
+- `buildGoModule.goModules` now sets `__structuredAttrs = true;` and `strictDeps = true;` Out-of-tree packages passing arguments incompatible with structured attributes should convert them to be compatible.
+
 - `gotosocial` has been updated to 0.22.0. This release contains a very long database migration, which should not be cancelled or interrupted under any circumstances.
  -  Postgres users: Following the migration, if you encounter slowdown on Postgres specifically (ie., timing out while loading timelines) you may need to run some manual database maintenance steps. Please check https://docs.gotosocial.org/en/stable/admin/database_maintenance/#postgres.
 
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index bbe918684a0f..a98c30b096a9 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -99,6 +99,9 @@ lib.extendMkDerivation {
               cacert
             ];
 
+            strictDeps = true;
+            __structuredAttrs = true;
+
             inherit (finalAttrs) src modRoot goSum;
 
             # The following inheritance behavior is not trivial to expect, and some may
