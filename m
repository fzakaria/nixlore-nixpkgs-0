From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] fetchPnpmDeps: allow hash to be overriden
Date: Thu, 05 Feb 2026 22:16:42 +0000
Message-ID: <487443.patch.119b0c4b23a8@nixpkgs.nixlore.dev>
In-Reply-To: <487443@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443/commits/119b0c4b23a8afbbb7555ed8f47ce65c243ebb14
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

umami seems to override
---
 pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
index 3306de27f4a8..65be39f97edc 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
@@ -23,7 +23,6 @@ lib.extendMkDerivation {
   constructDrv = stdenvNoCC.mkDerivation;
 
   excludeDrvArgNames = [
-    "hash"
     "pname"
   ];
 
@@ -186,6 +185,6 @@ lib.extendMkDerivation {
 
       # Only use sha256 SRI hashes
       outputHashAlgo = null;
-      outputHash = if hash != "" then hash else lib.fakeHash;
+      outputHash = if finalAttrs.hash != "" then finalAttrs.hash else lib.fakeHash;
     };
 }
