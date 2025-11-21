From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluesky-pds: fix build on darwin
Date: Fri, 21 Nov 2025 13:40:22 +0000
Message-ID: <463749.patch.55973b25fb80@nixpkgs.nixlore.dev>
In-Reply-To: <463749@nixpkgs.nixlore.dev>
References: <463749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463749/commits/55973b25fb807a657100476b46c365f7f2617afe
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluesky-pds/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bl/bluesky-pds/package.nix b/pkgs/by-name/bl/bluesky-pds/package.nix
index 078335951346..b2e0e607f392 100644
--- a/pkgs/by-name/bl/bluesky-pds/package.nix
+++ b/pkgs/by-name/bl/bluesky-pds/package.nix
@@ -12,6 +12,7 @@
   nixosTests,
   lib,
   nix-update-script,
+  cctools,
 }:
 
 let
@@ -39,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     pnpm_9.configHook
     removeReferencesTo
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    cctools.libtool
   ];
 
   # Required for `sharp` NPM dependency
