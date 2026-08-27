From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf-unwrapped: switch to fetchFromForgejo
Date: Thu, 27 Aug 2026 08:37:17 +0000
Message-ID: <556967.patch.dce51b7cf5f1@nixpkgs.nixlore.dev>
In-Reply-To: <556967@nixpkgs.nixlore.dev>
References: <556967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556967/commits/dce51b7cf5f11494d9b94f2e7cd23c295eb35321
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 154.0.1-2 there are no submodules anymore. When removing the flag
the fetcher does not use git anymore, at which point the old gitlab
fetcher fails to download the archive, because the repo is actually
hosted on forgejo now.

(cherry picked from commit 606bc4523a5da212f2c2033406c91bb2f41f9c02)
---
 pkgs/by-name/li/librewolf-unwrapped/src.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.nix b/pkgs/by-name/li/librewolf-unwrapped/src.nix
index 5270c1821773..44102c80fff4 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.nix
@@ -1,20 +1,19 @@
 {
   lib,
   fetchurl,
-  fetchFromGitLab,
+  fetchFromForgejo,
 }:
 let
   src = lib.importJSON ./src.json;
 in
 {
   inherit (src) packageVersion;
-  source = fetchFromGitLab (
+  source = fetchFromForgejo (
     src.source
     // {
       domain = "librewolf.dev";
       owner = "librewolf";
       repo = "source";
-      fetchSubmodules = true;
     }
   );
   firefox = fetchurl (
