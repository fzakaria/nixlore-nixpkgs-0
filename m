From: "Rory&" <root@rory.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] draupnir: add patch for package-lock.json
Date: Wed, 22 Jul 2026 11:57:45 +0000
Message-ID: <544522.patch.a3a1a2ea5e7b@nixpkgs.nixlore.dev>
In-Reply-To: <544522@nixpkgs.nixlore.dev>
References: <544522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544522/commits/a3a1a2ea5e7bf88514c694414035066b7d172bcc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds draupnir.git#4e63164 as patch in order to resolve an issue where the package-lock.json was out of sync with package.json, resolves a regression where draupnir builds under Nix now fail.

(cherry picked from commit bed958b104e3271d01bd075535fa60b96b2c994d)
---
 pkgs/by-name/dr/draupnir/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
index 4152c07609d2..590a7a4e298f 100644
--- a/pkgs/by-name/dr/draupnir/package.nix
+++ b/pkgs/by-name/dr/draupnir/package.nix
@@ -13,6 +13,7 @@
   cctools,
   nixosTests,
   nix-update-script,
+  fetchpatch2,
 }:
 let
   nodeSources = srcOnly nodejs_24;
@@ -36,7 +37,14 @@ buildNpmPackage (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin cctools.libtool;
 
-  npmDepsHash = "sha256-DvQM9Kr9Hc7/1OEZadZ1GvpAjfRmbdIcA6UDuFBQ+vo=";
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/the-draupnir-project/Draupnir/commit/4e63164046153c656050c6d0a325c79f1492153a.patch?full_index=1";
+      hash = "sha256-dVG0BAE8pATfGdcHvTV8jTC+OQP0gMB7v396MtJlG4o=";
+    })
+  ];
+
+  npmDepsHash = "sha256-7WAfSFfPQJ9d/U9hk5wypasSoU2JwkoCq/nKAnzFf1o=";
 
   preBuild = ''
     # install proper version and branch info
