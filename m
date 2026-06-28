From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] liblsl: fix static build
Date: Sun, 28 Jun 2026 07:14:03 +0000
Message-ID: <536218.patch.877696261fd8@nixpkgs.nixlore.dev>
In-Reply-To: <536218@nixpkgs.nixlore.dev>
References: <536218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536218/commits/877696261fd80f34ab7788bf4a341ee360c3d242
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblsl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/liblsl/package.nix b/pkgs/by-name/li/liblsl/package.nix
index 99f5bda4237d..75035e5fe257 100644
--- a/pkgs/by-name/li/liblsl/package.nix
+++ b/pkgs/by-name/li/liblsl/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "LSL_FRAMEWORK" false)
     (lib.cmakeBool "LSL_BUNDLED_BOOST" false)
     (lib.cmakeBool "LSL_BUNDLED_PUGIXML" false)
+    (lib.cmakeBool "LSL_BUILD_STATIC" stdenv.targetPlatform.isStatic)
   ];
 
   passthru.updateScript = nix-update-script { };
