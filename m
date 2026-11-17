From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluesky-pds: use nodejs_24
Date: Tue, 17 Nov 2026 10:39:56 +0000
Message-ID: <589455.patch.1d52cf411dd7@nixpkgs.nixlore.dev>
In-Reply-To: <589455@nixpkgs.nixlore.dev>
References: <589455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589455/commits/1d52cf411dd71aecefd4c243dc3bcd289ae2ca1d
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the bug fix was merged to nodejs sometime ago and both stable and
unstable have that version of nodejs.
---
 pkgs/by-name/bl/bluesky-pds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index 8167c4727329..3ce93068a36e 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -8,7 +8,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   fetchFromGitHub,
-  nodejs_22, # TODO: move back to 24
+  nodejs_24,
   vips,
   pkg-config,
   nixosTests,
@@ -19,7 +19,7 @@
 
 let
   # upstream bluesky-social/pds uses nodejs 22+ (aims for LTS)
-  nodejs = nodejs_22;
+  nodejs = nodejs_24;
   nodeSources = srcOnly nodejs;
   pythonEnv = python3.withPackages (p: [ p.setuptools ]);
   pnpm = pnpm_10;
