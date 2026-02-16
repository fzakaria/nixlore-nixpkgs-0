From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: replace `lib.trivial.release` with hardcode version
Date: Mon, 16 Feb 2026 09:17:12 +0000
Message-ID: <490979.patch.23d4bff98d9d@nixpkgs.nixlore.dev>
In-Reply-To: <490979@nixpkgs.nixlore.dev>
References: <490979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490979/commits/23d4bff98d9d114cac5c9ea6f174f10723a8fbb0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using `lib.trivial.release` here means we would need to do part of our release cycle in staging we do not want to do that so lets just hardcode it at "0" for now.
---
 pkgs/build-support/trivial-builders/default.nix | 2 +-
 pkgs/stdenv/generic/default.nix                 | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 4c7a35e15bb6..0a437fcb8854 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -714,7 +714,7 @@ rec {
           # turn off __structuredAttrs to unbreak substituteAll
           __structuredAttrs = false;
           pname = name;
-          version = lib.trivial.release + "pre-git";
+          version = "0";
           inherit meta;
           inherit depsTargetTargetPropagated;
           inherit propagatedBuildInputs;
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 74c64f080c2d..3bb4e1c8db9e 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -5,7 +5,7 @@ let
     argsStdenv@{
       name ? "stdenv",
       pname ? name,
-      version ? lib.trivial.release + "pre-git",
+      version ? "0",
       preHook ? "",
       initialPath,
 
