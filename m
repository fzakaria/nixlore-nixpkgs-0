From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.mixRelease: symlink mixFodDeps with MIX_DEPS_PATH
Date: Wed, 20 Aug 2025 16:55:34 +0000
Message-ID: <435322.patch.a9f3c3abbfc9@nixpkgs.nixlore.dev>
In-Reply-To: <435322@nixpkgs.nixlore.dev>
References: <435322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435322/commits/a9f3c3abbfc9007a4350540a2c613eb3f8dc7c0f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25a4bf11b3e8ed458ee7acedb2cd6552d7001229)
---
 pkgs/development/beam-modules/mix-release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index a898f0d5a789..ba70acdfd9b0 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -190,7 +190,7 @@ stdenv.mkDerivation (
         # Symlink deps to build root. Similar to above, but allows for mixFodDeps
         # Phoenix projects to find javascript assets.
         ${lib.optionalString (mixFodDeps != null) ''
-          ln -s ../deps ./
+          ln -s "$MIX_DEPS_PATH" ./deps
         ''}
 
         runHook postConfigure
