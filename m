From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cjson: add cmakeConfigModules/hasCmakeConfigModules
Date: Thu, 26 Nov 2026 09:43:29 +0000
Message-ID: <593517.patch.cd57ab1c188f@nixpkgs.nixlore.dev>
In-Reply-To: <593517@nixpkgs.nixlore.dev>
References: <593517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593517/commits/cd57ab1c188fdb35ef7f12ebf5bf915062500148
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjson/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cj/cjson/package.nix b/pkgs/by-name/cj/cjson/package.nix
index 5558e45994e9..3cd80d9f9030 100644
--- a/pkgs/by-name/cj/cjson/package.nix
+++ b/pkgs/by-name/cj/cjson/package.nix
@@ -48,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
   };
 
   __structuredAttrs = true;
@@ -59,5 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.matthiasbeyer ];
     platforms = lib.platforms.windows ++ lib.platforms.unix;
     pkgConfigModules = [ "libcjson" ];
+    cmakeConfigModules = [ "cJSON" ];
   };
 })
