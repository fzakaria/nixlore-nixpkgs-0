From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hobbits: fix build with pffft 1.3.0
Date: Wed, 11 Nov 2026 04:49:58 +0000
Message-ID: <586555.patch.ddaf4d8e6692@nixpkgs.nixlore.dev>
In-Reply-To: <586555@nixpkgs.nixlore.dev>
References: <586555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586555/commits/ddaf4d8e6692d2e00b2dbed3c967b80deddead26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hobbits/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ho/hobbits/package.nix b/pkgs/by-name/ho/hobbits/package.nix
index 2e5f1dbbd55d..8981bbcf3592 100644
--- a/pkgs/by-name/ho/hobbits/package.nix
+++ b/pkgs/by-name/ho/hobbits/package.nix
@@ -44,7 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.wrapQtAppsHook
   ];
 
-  cmakeFlags = [ (lib.cmakeBool "USE_SYSTEM_PFFFT" true) ];
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_PFFFT" true)
+    (lib.cmakeFeature "PFFFT_INCLUDE_DIRS" "${pffft}/include/pffft")
+  ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isAarch64 "-Wno-error=narrowing";
 
