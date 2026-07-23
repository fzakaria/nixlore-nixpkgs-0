From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nxv: 0.1.4 -> 0.6.0
Date: Thu, 23 Jul 2026 15:04:48 +0000
Message-ID: <544893.patch.1db84162b547@nixpkgs.nixlore.dev>
In-Reply-To: <544893@nixpkgs.nixlore.dev>
References: <544893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544893/commits/1db84162b54773809e040f95dd51e89af92c7012
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/utensils/nxv/compare/v0.1.4...v0.6.0
Changelog: https://github.com/utensils/nxv/blob/v0.6.0/CHANGELOG.md

fetchSubmodules is no longer needed: the vestigial nixpkgs submodule
is unused since the indexer moved to channel-release snapshots, and
has been removed upstream.

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/by-name/nx/nxv/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nx/nxv/package.nix b/pkgs/by-name/nx/nxv/package.nix
index 13b420dc4059..e4c03e90106f 100644
--- a/pkgs/by-name/nx/nxv/package.nix
+++ b/pkgs/by-name/nx/nxv/package.nix
@@ -8,17 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nxv";
-  version = "0.1.4";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "utensils";
     repo = "nxv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-714babrR7inR+zkFSk8eqho4GIvUn6ITj7S54i5UcBI=";
-    fetchSubmodules = true;
+    hash = "sha256-Ym30QiImry+3Io933SFQw5q6Lyl5p8nuidQhrXHSv54=";
   };
 
-  cargoHash = "sha256-oc/R/Z0dXqt6JTNCVzejTO2LEuTmiYHdn5WNsxQ8IHQ=";
+  cargoHash = "sha256-syAlYsXPxMUIyPNankujiVD3lXaAgGmr5v585ysxIWI=";
 
   # Tests use mockito which needs to bind to localhost
   __darwinAllowLocalNetworking = true;
@@ -32,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Find any version of any Nix package instantly";
     longDescription = ''
-      nxv indexes the entire nixpkgs git history to help you discover
+      nxv indexes nixpkgs channel releases (2016+) to help you discover
       when packages were added, which versions existed, and the exact
       commit to use with `nix shell nixpkgs/<commit>#package`.
     '';
