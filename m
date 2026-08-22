From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluesky-pds: fix better_sqlite3 crash
Date: Sat, 22 Aug 2026 11:37:19 +0000
Message-ID: <555368.patch.cd4bc5021840@nixpkgs.nixlore.dev>
In-Reply-To: <555368@nixpkgs.nixlore.dev>
References: <555368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555368/commits/cd4bc5021840a486e0a386564bcf51f31e3d673e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

downgrade to nodejs 22 for the time being until they fix the
node::ObjectWrap stuff

(cherry picked from commit 740cd992db764905081c63ac2c272f71ded08c45)
---
 pkgs/by-name/bl/bluesky-pds/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index 9850aa42dfed..0a244f06a7a4 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -8,19 +8,18 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   fetchFromGitHub,
-  nodejs_24,
+  nodejs_22, # TODO: move back to 24
   vips,
   pkg-config,
   nixosTests,
   lib,
   nix-update-script,
   cctools,
-  fetchpatch2,
 }:
 
 let
-  # upstream bluesky-social/atproto uses nodejs 22+
-  nodejs = nodejs_24;
+  # upstream bluesky-social/pds uses nodejs 22+ (aims for LTS)
+  nodejs = nodejs_22;
   nodeSources = srcOnly nodejs;
   pythonEnv = python3.withPackages (p: [ p.setuptools ]);
   pnpm = pnpm_10;
