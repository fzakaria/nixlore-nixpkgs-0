From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: replace lib.trivial.release with hardcode version (hack)
Date: Fri, 08 May 2026 08:37:31 +0000
Message-ID: <517985.patch.d3ab010c1f74@nixpkgs.nixlore.dev>
In-Reply-To: <517985@nixpkgs.nixlore.dev>
References: <517985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517985/commits/d3ab010c1f7439b9fe1e654b3dee10d04106eeb7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the actual version we want to hardcode here, but due to the upcomming branch-of we need this version to not beaffected by the release version, but it also needs to stay exatly the same as we do not want to rebuild `stdenv` anymore post branch-of.
---
 pkgs/build-support/trivial-builders/default.nix | 2 +-
 pkgs/stdenv/generic/default.nix                 | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 3e9a8f15bb4a..7123c33877d1 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -731,7 +731,7 @@ rec {
           # turn off __structuredAttrs to unbreak substituteAll
           __structuredAttrs = false;
           pname = name;
-          version = lib.trivial.release + "pre-git";
+          version = "26.05pre-git";
           inherit meta;
           inherit depsTargetTargetPropagated;
           inherit propagatedBuildInputs;
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 8d7f00032bfd..88fd009a3836 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -5,7 +5,7 @@ let
     argsStdenv@{
       name ? "stdenv",
       pname ? name,
-      version ? lib.trivial.release + "pre-git",
+      version ? "26.05pre-git",
       preHook ? "",
       initialPath,
 
