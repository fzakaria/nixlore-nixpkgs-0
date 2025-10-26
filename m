From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo-lts: 11.0.6 -> 11.0.7
Date: Sun, 26 Oct 2025 13:10:05 +0000
Message-ID: <455845.patch.eb51b9a531e0@nixpkgs.nixlore.dev>
In-Reply-To: <455845@nixpkgs.nixlore.dev>
References: <455845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455845/commits/eb51b9a531e082b5c8bbe3f7abb85550692df9b6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/forgejo/forgejo/releases/tag/v11.0.7
---
 pkgs/by-name/fo/forgejo/generic.nix | 9 ---------
 pkgs/by-name/fo/forgejo/lts.nix     | 4 ++--
 2 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index b0820560c1e1..1db5124e8fd5 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -12,7 +12,6 @@
   bash,
   brotli,
   buildGoModule,
-  fetchpatch,
   forgejo,
   git,
   gzip,
@@ -84,14 +83,6 @@ buildGoModule rec {
 
   patches = [
     ./static-root-path.patch
-  ]
-  ++ lib.optionals lts [
-    (fetchpatch {
-      # fix for go 1.25.2 stricter ipv6 parsing, remove for LTS > 11.0.6
-      name = "fix-test-ipv6-go125.patch";
-      url = "https://codeberg.org/forgejo/forgejo/commit/0d9a8e3fa2cf9228290ed1a9a5767e6ba204edd7.patch";
-      hash = "sha256-AM4/kgCXSU5Bj8aOObm6qyeL1SEpeFhmlT42lMJ2o08=";
-    })
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/fo/forgejo/lts.nix b/pkgs/by-name/fo/forgejo/lts.nix
index 86d29a924da5..74fd06a8370b 100644
--- a/pkgs/by-name/fo/forgejo/lts.nix
+++ b/pkgs/by-name/fo/forgejo/lts.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "11.0.6";
-  hash = "sha256-7rX0B1db0HbZa/em3hX+yzAi4rqsDysJPx3dIInGxpY=";
+  version = "11.0.7";
+  hash = "sha256-svNysySAE50rgTXTyPiZDv0lQfYGgdgoc5+9GXxv3Bw=";
   npmDepsHash = "sha256-1lY08jBTx3DRhoaup02076EL9n85y57WCsS/cNcM4aw=";
   vendorHash = "sha256-Jh8u+iCBhYdKcLj4IzcKtJBnzvclvUeYbR/hjMN+cPs=";
   lts = true;
