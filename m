From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] exult: add darwin test patch
Date: Wed, 11 Nov 2026 21:49:22 +0000
Message-ID: <586923.patch.8ce391b48894@nixpkgs.nixlore.dev>
In-Reply-To: <586923@nixpkgs.nixlore.dev>
References: <586923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586923/commits/8ce391b48894043efb0c3d7eb3f4be338765212d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exult/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exult/package.nix b/pkgs/by-name/ex/exult/package.nix
index 3f5f0720d1b7..e23cb41e427b 100644
--- a/pkgs/by-name/ex/exult/package.nix
+++ b/pkgs/by-name/ex/exult/package.nix
@@ -57,10 +57,16 @@ stdenv.mkDerivation (finalAttrs: {
     ./bundled-mods.patch
     ./game-data-in-home.patch
     (fetchpatch2 {
+      name = "metainfo-add-1.12-releases.patch";
       url = "https://github.com/exult/exult/commit/6baa6d252fdbc9212b09e59b95c4838b7e3e63c3.patch?full_index=1";
       hash = "sha256-424sACGG8rZpBZjtBvINZwEwG2w3FpcyJDi0Qy3zWrQ=";
       includes = [ "desktop/*.metainfo.xml" ];
-      name = "metainfo-add-1.12-releases.patch";
+    })
+    # https://github.com/exult/exult/commit/f3fcdb521bcf5531256abf07538b50fc2d33a425
+    (fetchpatch2 {
+      name = "mockup-palette-size.patch";
+      url = "https://github.com/exult/exult/commit/f3fcdb521bcf5531256abf07538b50fc2d33a425.patch?full_index=1";
+      hash = "sha256-6UBIXif8T+8bHy1PLz7rMQBI56BrT8g7rHUqPHaa3UU=";
     })
   ];
 
@@ -111,8 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableTools [ "--enable-shp-thumbnailer=ingame" ];
 
-  # mockup check aborts on Darwin
-  doCheck = enableTools && !stdenv.hostPlatform.isDarwin;
+  doCheck = enableTools;
   preCheck = ''
     export SDL_VIDEODRIVER=dummy
   '';
