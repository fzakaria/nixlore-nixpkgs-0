From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cmake: clean up static build fix
Date: Wed, 18 Nov 2026 16:36:02 +0000
Message-ID: <589988.patch.d31e53ed347b@nixpkgs.nixlore.dev>
In-Reply-To: <589988@nixpkgs.nixlore.dev>
References: <589988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589988/commits/d31e53ed347b743d69c1944ca714a01f61b0af0b
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index a1c9d0035368..ea64a7b03bf6 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -135,8 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   # bootstrap is not autoconf and rejects --enable-static/--disable-shared
-  # FIXME: rebuild avoidance, drop optionalDrvAttr in staging
-  dontAddStaticConfigureFlags = lib.optionalDrvAttr stdenv.hostPlatform.isStatic true;
+  dontAddStaticConfigureFlags = true;
 
   preConfigure = ''
     substituteInPlace Modules/Platform/UnixPaths.cmake \
