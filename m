From: "James Alseth" <james@jalseth.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp: revert __structuredAttrs
Date: Sun, 14 Jun 2026 07:16:13 +0000
Message-ID: <531581.patch.b5f702439e92@nixpkgs.nixlore.dev>
In-Reply-To: <531581@nixpkgs.nixlore.dev>
References: <531581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531581/commits/b5f702439e92f29dce5cd933a8f0cfe7baf46d19
X-GitHub-Login: jalseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert the `__structuredAttrs = true` added in b08f524 (#526359). This
causes GIMP to crash at runtime.

Fixes #531558.
---
 pkgs/applications/graphics/gimp/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 89a8c9f1cbd8..59d035b32d97 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -338,8 +338,6 @@ stdenv.mkDerivation (finalAttrs: {
     gtk = gtk3;
   };
 
-  __structuredAttrs = true;
-
   meta = {
     description = "GNU Image Manipulation Program";
     homepage = "https://www.gimp.org/";
