From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "python3Packages.pgvector: temporarily disable checkPhase"
Date: Sat, 19 Jul 2025 16:32:10 +0000
Message-ID: <426704.patch.43fddf04c0d0@nixpkgs.nixlore.dev>
In-Reply-To: <426704@nixpkgs.nixlore.dev>
References: <426704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426704/commits/43fddf04c0d04300c5859c2853965d725ed5e8cf
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 39767f902ebfc8ecd9722ee085cad51e0100aac7.
---
 pkgs/development/python-modules/pgvector/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
index 377535d893c8..cc604bc87997 100644
--- a/pkgs/development/python-modules/pgvector/default.nix
+++ b/pkgs/development/python-modules/pgvector/default.nix
@@ -42,10 +42,6 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
-  # Temporarily disabled until the following is solved:
-  # https://github.com/NixOS/nixpkgs/pull/425384
-  doCheck = false;
-
   nativeCheckInputs = [
     asyncpg
     django
