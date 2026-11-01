From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-libev: fix typos and static build
Date: Sun, 01 Nov 2026 18:09:45 +0000
Message-ID: <581864.patch.5c0086dc5a47@nixpkgs.nixlore.dev>
In-Reply-To: <581864@nixpkgs.nixlore.dev>
References: <581864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581864/commits/5c0086dc5a4719b6a34a0974e0e61f28fcc8c3f6
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadowsocks-libev/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shadowsocks-libev/package.nix b/pkgs/by-name/sh/shadowsocks-libev/package.nix
index ba39aeda7f71..32e950930093 100644
--- a/pkgs/by-name/sh/shadowsocks-libev/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-libev/package.nix
@@ -60,9 +60,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "WITH_STATIC" false)
-    (lib.cmakeBool "-DCMAKE_BUILD_WITH_INSTALL_NAME_DIR" true)
+    (lib.cmakeBool "CMAKE_BUILD_WITH_INSTALL_NAME_DIR" true)
     # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
-    (lib.cmakeBool "-DCMAKE_SKIP_BUILD_RPATH" true)
+    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isStatic [
+    # Targets are explicitly marked SHARED which we can override like this
+    (lib.cmakeFeature "CMAKE_PROJECT_INCLUDE" "${builtins.toFile "disable-shared-libs.cmake" ''
+      set_property(GLOBAL PROPERTY TARGET_SUPPORTS_SHARED_LIBS FALSE)
+    ''}")
   ];
 
   postPatch = ''
