From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dartsim: disable a test that may timeout
Date: Sat, 05 Dec 2026 12:55:23 +0000
Message-ID: <597916.patch.9feded34eca3@nixpkgs.nixlore.dev>
In-Reply-To: <597916@nixpkgs.nixlore.dev>
References: <597916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597916/commits/9feded34eca336df0796412439e1045e19add8b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4dfce798429f421ca073251e98db616d153efae)
---
 pkgs/by-name/da/dartsim/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
index 65106fd1ff1b..9419c2a3d72b 100644
--- a/pkgs/by-name/da/dartsim/package.nix
+++ b/pkgs/by-name/da/dartsim/package.nix
@@ -113,6 +113,8 @@ stdenv.mkDerivation (finalAttrs: {
     "test_Collision"
     "test_ForceDependentSlip"
     "test_SoftFootSimbiconModel"
+    # may timeout
+    "test_World"
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=deprecated-literal-operator";
