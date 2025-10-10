From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ntirpc: clean up postPatch
Date: Fri, 10 Oct 2025 13:03:21 +0000
Message-ID: <450676.patch.c2e34d5c2316@nixpkgs.nixlore.dev>
In-Reply-To: <450676@nixpkgs.nixlore.dev>
References: <450676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450676/commits/c2e34d5c2316ff965654ba3d2e5b96befd46dcd0
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntirpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntirpc/package.nix b/pkgs/by-name/nt/ntirpc/package.nix
index d1330e83c59e..e3f99bcc380c 100644
--- a/pkgs/by-name/nt/ntirpc/package.nix
+++ b/pkgs/by-name/nt/ntirpc/package.nix
@@ -29,8 +29,8 @@ stdenv.mkDerivation rec {
       "cmake_minimum_required(VERSION 2.6.3)" \
       "cmake_minimum_required(VERSION 3.10)"
 
-    substituteInPlace ntirpc/netconfig.h --replace "/etc/netconfig" "$out/etc/netconfig"
-    sed '1i#include <assert.h>' -i src/work_pool.c
+    substituteInPlace ntirpc/netconfig.h --replace-fail \
+      "/etc/netconfig" "$out/etc/netconfig"
   '';
 
   nativeBuildInputs = [ cmake ];
