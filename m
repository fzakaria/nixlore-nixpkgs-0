From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/45] mission-planner: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:37:02 +0000
Message-ID: <492165.patch.039e73bbd150@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/039e73bbd1500248991de1a3138a7d200f07897f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mission-planner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mission-planner/package.nix b/pkgs/by-name/mi/mission-planner/package.nix
index fcc76a92180a..662ae3430fa9 100644
--- a/pkgs/by-name/mi/mission-planner/package.nix
+++ b/pkgs/by-name/mi/mission-planner/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     runHook postUnpack
   '';
 
-  AOT_FILES = [
+  env.AOT_FILES = toString [
     "MissionPlanner.exe"
     "MissionPlanner.*.dll"
   ];
