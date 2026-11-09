From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eureka-editor: fix darwin build
Date: Mon, 09 Nov 2026 15:18:38 +0000
Message-ID: <585523.patch.faf39be6ee98@nixpkgs.nixlore.dev>
In-Reply-To: <585523@nixpkgs.nixlore.dev>
References: <585523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585523/commits/faf39be6ee98637fddf75ef426b217a6e9cad2e0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eureka-editor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/eu/eureka-editor/package.nix b/pkgs/by-name/eu/eureka-editor/package.nix
index ad7bb0b50c40..abb3680b29f3 100644
--- a/pkgs/by-name/eu/eureka-editor/package.nix
+++ b/pkgs/by-name/eu/eureka-editor/package.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "FLTK_SKIP_FLUID" true)
     (lib.cmakeBool "ENABLE_UNIT_TESTS" false)
     (lib.cmakeBool "USE_SYSTEM_FLTK" true)
+    (lib.cmakeFeature "CMAKE_OSX_DEPLOYMENT_TARGET" stdenv.hostPlatform.darwinMinVersion)
   ];
 
   env.NIX_CFLAGS_COMPILE = "-I${lib.getDev cairo}/include/cairo";
