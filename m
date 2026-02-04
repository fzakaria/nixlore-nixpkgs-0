From: "Ion Agorria" <ion@agorria.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdrm: Enable tegra for linux platform instead of ARM arch
Date: Wed, 04 Feb 2026 13:03:59 +0000
Message-ID: <486912.patch.9d433abc2bb0@nixpkgs.nixlore.dev>
In-Reply-To: <486912@nixpkgs.nixlore.dev>
References: <486912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486912/commits/9d433abc2bb0db5733db0bb15ff531aba3ce6bfa
X-GitHub-Login: IonAgorria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This aligns flag as the rest of SoCs like omap and etnaviv
and helps finding headers for development in hosts outside
ARM arch
---
 pkgs/by-name/li/libdrm/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdrm/package.nix b/pkgs/by-name/li/libdrm/package.nix
index 820861c6d643..a1c0497421e8 100644
--- a/pkgs/by-name/li/libdrm/package.nix
+++ b/pkgs/by-name/li/libdrm/package.nix
@@ -47,9 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "intel" withIntel)
     (lib.mesonEnable "omap" stdenv.hostPlatform.isLinux)
     (lib.mesonEnable "valgrind" withValgrind)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch [
-    "-Dtegra=enabled"
+    (lib.mesonEnable "tegra" stdenv.hostPlatform.isLinux)
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
     "-Detnaviv=disabled"
