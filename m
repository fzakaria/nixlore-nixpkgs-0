From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harfbuzz: enable raster, vector and GPU libraries by default
Date: Sat, 07 Nov 2026 11:36:32 +0000
Message-ID: <584393.patch.a8188b77236f@nixpkgs.nixlore.dev>
In-Reply-To: <584393@nixpkgs.nixlore.dev>
References: <584393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584393/commits/a8188b77236f734484ace8f562385a4612128707
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream stabilized these libraries in 15.0.0.

https://github.com/harfbuzz/harfbuzz/releases/tag/15.0.0
---
 pkgs/by-name/ha/harfbuzz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index 9876942b8092..b7181a4ed6c0 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -13,9 +13,9 @@
   withIntrospection ?
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  withRaster ? false,
-  withVector ? false,
-  withGPU ? false,
+  withRaster ? true,
+  withVector ? true,
+  withGPU ? true,
   withCairo ? false,
   cairo,
   icu,
