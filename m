From: "Kalle Virtaneva" <kallev@mercury.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nodejs{,-slim}:_24_LTS_=E2=86=92_26_LTS?=
Date: Thu, 29 Oct 2026 23:35:09 +0000
Message-ID: <580723.patch.64246ff56d2f@nixpkgs.nixlore.dev>
In-Reply-To: <580723@nixpkgs.nixlore.dev>
References: <580723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580723/commits/64246ff56d2f6ec7b6abf001600b5b05dd858205
X-GitHub-Login: kallevmercury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node.js 26 is LTS since 26.13.0, released on 2026-10-28.

https://nodejs.org/en/blog/release/v26.13.0
---
 doc/release-notes/rl-2705.section.md | 4 +++-
 pkgs/top-level/all-packages.nix      | 4 ++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b79171f41fac..b4c762616e38 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -3,7 +3,9 @@
 ## Highlights {#sec-nixpkgs-release-27.05-highlights}
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- Node.js default version has been updated from 24 LTS to 26 LTS.
+  This introduces some breaking changes; refer to the [Node.js 26 changelog](https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V26.md) for details.
+  Node.js 26 no longer ships Corepack, so `nodejs` no longer provides a `corepack` executable; use the standalone `corepack` package instead.
 
 ## Backward Incompatibilities {#sec-nixpkgs-release-27.05-incompatibilities}
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6f4e0284987..7a58fce0e449 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2169,8 +2169,8 @@ with pkgs;
     withCloudUi = true;
   };
 
-  nodejs = nodejs_24;
-  nodejs-slim = nodejs-slim_24;
+  nodejs = nodejs_26;
+  nodejs-slim = nodejs-slim_26;
 
   nodejs-slim_22 = callPackage ../development/web/nodejs/v22.nix { };
   nodejs_22 = callPackage ../development/web/nodejs/symlink.nix { nodejs-slim = nodejs-slim_22; };
