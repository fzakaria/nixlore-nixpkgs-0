From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] cmake: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:17 +0000
Message-ID: <447520.patch.dd75a323f53e@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/dd75a323f53e209268e29201970c3e695043a076
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index fc039fa5e4db..2663187c76db 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -185,6 +185,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "CMAKE_USE_OPENSSL" useOpenSSL)
       (lib.cmakeBool "BUILD_CursesDialog" cursesUI)
     ]
+    ++ lib.optional stdenv.hostPlatform.isCygwin (lib.cmakeFeature "CMAKE_C_FLAGS" "-D_GNU_SOURCE")
   );
 
   # make install attempts to use the just-built cmake
