From: "Simon Gardling" <titaniumtown@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nufraw: Fix build for GCC 15
Date: Thu, 01 Jan 2026 20:31:20 +0000
Message-ID: <476022.patch.f37fffd7dc44@nixpkgs.nixlore.dev>
In-Reply-To: <476022@nixpkgs.nixlore.dev>
References: <476022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476022/commits/f37fffd7dc44346222d85cf2c686fb095f549fa0
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/nufraw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/nufraw/default.nix b/pkgs/applications/graphics/nufraw/default.nix
index 28c1f0b369fa..8a9fc312edb5 100644
--- a/pkgs/applications/graphics/nufraw/default.nix
+++ b/pkgs/applications/graphics/nufraw/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     "--enable-dst-correction"
   ];
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
+  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing -Wno-error=incompatible-pointer-types -std=gnu17";
 
   postInstall = lib.optionalString addThumbnailer ''
     mkdir -p $out/share/thumbnailers
