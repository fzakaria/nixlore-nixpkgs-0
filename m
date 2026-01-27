From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ada: build shared libs
Date: Tue, 27 Jan 2026 07:59:59 +0000
Message-ID: <484308.patch.c304999c6fcd@nixpkgs.nixlore.dev>
In-Reply-To: <484308@nixpkgs.nixlore.dev>
References: <484308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484308/commits/c304999c6fcd97d351c04631de139a16bf2577a8
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/ada/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ad/ada/package.nix b/pkgs/by-name/ad/ada/package.nix
index 9c452cb9f5e0..2fd8971ecc7a 100644
--- a/pkgs/by-name/ad/ada/package.nix
+++ b/pkgs/by-name/ad/ada/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ADA_TOOLS" false)
     (lib.cmakeBool "ADA_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "ADA_USE_SIMDUTF" true)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
     (lib.cmakeBool "CPM_USE_LOCAL_PACKAGES" true)
   ];
