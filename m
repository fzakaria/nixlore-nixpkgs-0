From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydra: remove entry from all-packages
Date: Mon, 08 Dec 2025 10:16:27 +0000
Message-ID: <468932.patch.93101b340bde@nixpkgs.nixlore.dev>
In-Reply-To: <468932@nixpkgs.nixlore.dev>
References: <468932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468932/commits/93101b340bded560abdd6b72635c0845354933f0
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entry in `all-packages.nix` was left in while moving to `by-name` with a
[reference to the docs]. This recommendation had [since changed] and this
commit aligns the expression with the new recommendation.

[reference to the docs]: https://github.com/NixOS/nixpkgs/pull/338097#discussion_r1735598200
[since changed]: https://github.com/NixOS/nixpkgs/commit/4664ae4470091fe7b74040ad730f8039fd737216
---
 pkgs/by-name/hy/hydra/package.nix | 4 +++-
 pkgs/top-level/all-packages.nix   | 2 --
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 4dab94d9e0b5..ce7fe38851f5 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  nix,
+  nixVersions,
   perlPackages,
   buildEnv,
   makeWrapper,
@@ -50,6 +50,8 @@
 }:
 
 let
+  nix = nixVersions.nix_2_32;
+
   perlDeps = buildEnv {
     name = "hydra-perl-deps";
     paths =
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4576fe48dc9d..a82c4e3af94e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7414,8 +7414,6 @@ with pkgs;
       hunspell.withDicts
       (_: dicts);
 
-  hydra = callPackage ../by-name/hy/hydra/package.nix { nix = nixVersions.nix_2_32; };
-
   icu-versions = callPackages ../development/libraries/icu { };
   inherit (icu-versions)
     icu60
