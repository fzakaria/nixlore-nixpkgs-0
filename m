From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sane-backends: fixes cross
Date: Mon, 30 Nov 2026 19:55:29 +0000
Message-ID: <595762.patch.1d8840d02d50@nixpkgs.nixlore.dev>
In-Reply-To: <595762@nixpkgs.nixlore.dev>
References: <595762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595762/commits/1d8840d02d50b2885e384c69ed4589ee79ca9583
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old patch to fix cross stopped applying with an autotools update. It
was removed in https://github.com/NixOS/nixpkgs/pull/586831, breaking
cross.

This restores cross by applying an upstream patch which is not present
in a release yet. This patch fixes the autotools source files so it
should not break on autotools updates.
---
 pkgs/applications/graphics/sane/backends/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 874614a408ba..c8b20875b3a1 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -76,6 +76,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/sane-project/backends/-/commit/ebd4d82bd7a6b8c57870dbfb492e4c186cf584d8.patch";
       hash = "sha256-vHtv+OMA0f9JR1ReshTg8IOgcZf7cnV7chitRBBCAg4=";
     })
+    # fix cross. Remove on next release
+    (fetchpatch {
+      url = "https://gitlab.com/sane-project/backends/-/commit/9e8313bbd07694723e3bbd732801e2c34258a846.patch";
+      hash = "sha256-6dN8HoXQ6LqhWegaImtQZUMmee8RjffvXVyQ/NDdxPg=";
+    })
 
     # search /run/current-system for backends and /etc/sane.d for config
     ./paths.patch
