From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] metals: drop dead coursier resolvers
Date: Fri, 14 Aug 2026 21:07:57 +0000
Message-ID: <552786.patch.10a319331c44@nixpkgs.nixlore.dev>
In-Reply-To: <552786@nixpkgs.nixlore.dev>
References: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786/commits/10a319331c44455432260202d872cdc9d36b63d7
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bintray shut down in 2021, and sonatype:snapshots has no business
resolving a release artifact. Neither contributes anything: fetching the
dependencies with them removed produces the same hash, so the store path
does not move.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/me/metals/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index 05ee878fe6d6..6e56a47d2bb8 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -15,9 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "metals-deps-${finalAttrs.version}";
     buildCommand = ''
       export COURSIER_CACHE=$(pwd)
-      ${coursier}/bin/cs fetch org.scalameta:metals_2.13:${finalAttrs.version} org.scalameta:metals-mcp_2.13:${finalAttrs.version} \
-        -r bintray:scalacenter/releases \
-        -r sonatype:snapshots > deps
+      ${coursier}/bin/cs fetch org.scalameta:metals_2.13:${finalAttrs.version} org.scalameta:metals-mcp_2.13:${finalAttrs.version} > deps
       mkdir -p $out/share/java
       cp $(< deps) $out/share/java/
     '';
