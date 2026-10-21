From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: match upstream nix package to fix crash on startup
Date: Wed, 21 Oct 2026 16:18:21 +0000
Message-ID: <576907.patch.f1e31d8f8594@nixpkgs.nixlore.dev>
In-Reply-To: <576907@nixpkgs.nixlore.dev>
References: <576907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576907/commits/f1e31d8f85948c8ca166b9fc6a727072840e6b8b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://redirect.github.com/anomalyco/opencode/pull/56889
---
 pkgs/by-name/op/opencode/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index e0b2179f9321..9347677f297c 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -43,7 +43,7 @@ let
         export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
         bun install \
           --cpu="*" \
-          --filter '!./' \
+          --filter './' \
           --filter './packages/cli' \
           --filter './packages/desktop' \
           --filter './packages/app' \
@@ -77,8 +77,7 @@ let
       # NOTE: Required else we get errors that our fixed-output derivation references store paths
       dontFixup = true;
 
-      outputHash = "sha256-yUwO2MSg09KcnnoJ0YJ4/qBNPx0nQ2Z8ST+xlOoFIio=";
-      outputHashAlgo = "sha256";
+      outputHash = "sha256-Z+0RJzeJHSfEeDFs0kF8CCr2/Xoi2mWrRH40zgKXLww=";
       outputHashMode = "recursive";
     };
 in
