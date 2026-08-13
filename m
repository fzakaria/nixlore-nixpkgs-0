From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: pin nodejs to fix coredump
Date: Thu, 13 Aug 2026 20:46:35 +0000
Message-ID: <552419.patch.9b44e49d0de6@nixpkgs.nixlore.dev>
In-Reply-To: <552419@nixpkgs.nixlore.dev>
References: <552419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552419/commits/9b44e49d0de68bd2017cfafa72880e3844387a5a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d2c280eeeb0409bad4ad2f12b9e835195c48276b)
---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index cd7d05205f09..7f73cd3d3690 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -9,6 +9,7 @@
   edition ? "oss",
   environmentVariables ? { },
   nixosTests,
+  nodejs_22,
 }:
 
 assert lib.assertOneOf "databaseType" databaseType [
@@ -47,6 +48,7 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-LR4UO2xrTLKmemDVsJWtEQoV2bDy6U2ahxTtA+SDymI=";
   };
 
+  nodejs = nodejs_22;
   npmDepsFetcherVersion = 2;
   npmDepsHash = "sha256-EBectG1zNdUb30SlhAzy9rCwF/mYHAV4HZTRbk2CbDY=";
 
