From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librewolf-unwrapped: move source to librewolf.dev
Date: Tue, 18 Aug 2026 22:30:17 +0000
Message-ID: <554094.patch.5c3a2199027a@nixpkgs.nixlore.dev>
In-Reply-To: <554094@nixpkgs.nixlore.dev>
References: <554094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554094/commits/5c3a2199027aabfc91f5c2986549093c4d23cc06
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply path from Hythera https://github.com/NixOS/nixpkgs/pull/553838#pullrequestreview-4961566683

(cherry picked from commit 9ff29eaa743e64dd663930de5b50b2b44f5bfd67)
---
 pkgs/by-name/li/librewolf-unwrapped/src.nix    | 5 +++--
 pkgs/by-name/li/librewolf-unwrapped/update.nix | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/src.nix b/pkgs/by-name/li/librewolf-unwrapped/src.nix
index fd8e8a7656bc..5270c1821773 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/src.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/src.nix
@@ -1,16 +1,17 @@
 {
   lib,
   fetchurl,
-  fetchFromCodeberg,
+  fetchFromGitLab,
 }:
 let
   src = lib.importJSON ./src.json;
 in
 {
   inherit (src) packageVersion;
-  source = fetchFromCodeberg (
+  source = fetchFromGitLab (
     src.source
     // {
+      domain = "librewolf.dev";
       owner = "librewolf";
       repo = "source";
       fetchSubmodules = true;
diff --git a/pkgs/by-name/li/librewolf-unwrapped/update.nix b/pkgs/by-name/li/librewolf-unwrapped/update.nix
index db09200e5520..d9d3e3d1cc44 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/update.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/update.nix
@@ -33,7 +33,7 @@ writeScript "update-librewolf" ''
   }
   set -euo pipefail
 
-  latestTag=$(curl "https://codeberg.org/api/v1/repos/librewolf/source/tags?page=1&limit=1" | jq -r .[0].name)
+  latestTag=$(curl "https://librewolf.dev/api/v1/repos/librewolf/source/tags?page=1&limit=1" | jq -r .[0].name)
   echo "latestTag=$latestTag"
 
   srcJson=pkgs/by-name/li/librewolf-unwrapped/src.json
@@ -45,7 +45,7 @@ writeScript "update-librewolf" ''
   fi
 
   prefetchOut=$(mktemp)
-  repoUrl=https://codeberg.org/librewolf/source.git
+  repoUrl=https://librewolf.dev/librewolf/source.git
   nix-prefetch-git $repoUrl --quiet --rev $latestTag --fetch-submodules > $prefetchOut
   srcDir=$(jq -r .path < $prefetchOut)
   srcHash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 $(jq -r .sha256 < $prefetchOut))
