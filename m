From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: avoid manual assert
Date: Tue, 22 Jul 2025 17:58:33 +0000
Message-ID: <427526.patch.eff6b9a635db@nixpkgs.nixlore.dev>
In-Reply-To: <427526@nixpkgs.nixlore.dev>
References: <427526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427526/commits/eff6b9a635db905dd019cb87aecc07d49ae01dca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package already sets `meta.platforms` accordingly, so will fail to
evaluate on other platforms anyway. Relying on `meta.platforms` has the
advantage that CI doesn't need to work around these eval failures in
hacky ways.

(cherry picked from commit 5a1f6683338cb489a8955078e3a65e55728a24b2)
---
 pkgs/applications/networking/dropbox/default.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index e912604623cb..6795540c603c 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -6,15 +6,6 @@
   makeDesktopItem,
 }:
 
-let
-  platforms = [
-    "i686-linux"
-    "x86_64-linux"
-  ];
-in
-
-assert lib.elem stdenv.hostPlatform.system platforms;
-
 # Dropbox client to bootstrap installation.
 # The client is self-updating, so the actual version may be newer.
 let
@@ -23,7 +14,7 @@ let
       x86_64-linux = "217.4.4417";
       i686-linux = "206.3.6386";
     }
-    .${stdenv.hostPlatform.system};
+    .${stdenv.hostPlatform.system} or "";
 
   arch =
     {
