From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] harfbuzz: fix passthru.tests.pkg-config
Date: Fri, 20 Nov 2026 13:27:36 +0000
Message-ID: <590860.patch.eb6919a4ba52@nixpkgs.nixlore.dev>
In-Reply-To: <590860@nixpkgs.nixlore.dev>
References: <590860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590860/commits/eb6919a4ba52c2575a78da146bb776c6f3fa059d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harfbuzz/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/harfbuzz/package.nix b/pkgs/by-name/ha/harfbuzz/package.nix
index 52927065eab8..c71f7306fcec 100644
--- a/pkgs/by-name/ha/harfbuzz/package.nix
+++ b/pkgs/by-name/ha/harfbuzz/package.nix
@@ -168,8 +168,8 @@ stdenv.mkDerivation (finalAttrs: {
       "harfbuzz"
       "harfbuzz-gobject"
       "harfbuzz-subset"
-      "harfbuzz-vector"
     ]
+    ++ (lib.optional withVector "harfbuzz-vector")
     ++ (lib.optional withIcu "harfbuzz-icu")
     ++ (lib.optional withRaster "harfbuzz-raster")
     ++ (lib.optional withCairo "harfbuzz-cairo");
