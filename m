From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fribidi: add comment about depsBuildBuild
Date: Sun, 27 Sep 2026 09:17:46 +0000
Message-ID: <567387.patch.8c23ee12e568@nixpkgs.nixlore.dev>
In-Reply-To: <567387@nixpkgs.nixlore.dev>
References: <567387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567387/commits/8c23ee12e5689005a5c61ede128612f14b0e4caf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a82a2223107ebc112d76c44b4897466a03ef9779)
---
 pkgs/by-name/fr/fribidi/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix
index 5231148cdc5c..e477ea043979 100644
--- a/pkgs/by-name/fr/fribidi/package.nix
+++ b/pkgs/by-name/fr/fribidi/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
+  # necessary to compile helper which runs during build to generate tables
+  # see gen.tab/meson.build for details
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
   mesonFlags = lib.mapAttrsToList lib.mesonBool {
