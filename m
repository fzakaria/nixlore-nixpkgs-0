From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mainsail: update nodejs to version 22
Date: Fri, 08 May 2026 10:56:17 +0000
Message-ID: <518024.patch.308a5b74c99a@nixpkgs.nixlore.dev>
In-Reply-To: <518024@nixpkgs.nixlore.dev>
References: <518024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518024/commits/308a5b74c99a2a813c9979bf338a838991228aa3
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #515284.

I pinned the version because it does not build with nodejs 24, and is known to have had issues in the past (#477516).

Would be awesome if maintainers could open an issue upstream for them to update their requirements :).
---
 pkgs/by-name/ma/mainsail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mainsail/package.nix b/pkgs/by-name/ma/mainsail/package.nix
index b4930f6d226b..3536a2255124 100644
--- a/pkgs/by-name/ma/mainsail/package.nix
+++ b/pkgs/by-name/ma/mainsail/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  nodejs_20,
+  nodejs_22,
 }:
 
 buildNpmPackage rec {
@@ -18,7 +18,7 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-HIErBrQ0VP4vdCFZe7uT5b1q+QdSSf08CIQmNcSryZ8=";
 
-  nodejs = nodejs_20;
+  nodejs = nodejs_22;
 
   # Prevent Cypress binary download.
   env.CYPRESS_INSTALL_BINARY = 0;
