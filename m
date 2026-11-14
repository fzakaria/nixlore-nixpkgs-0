From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] casacpp: fix build
Date: Sat, 14 Nov 2026 04:34:23 +0000
Message-ID: <587961.patch.25fc523f49ff@nixpkgs.nixlore.dev>
In-Reply-To: <587961@nixpkgs.nixlore.dev>
References: <587961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587961/commits/25fc523f49ff69e6eea4fe3fe775389c5e856a7f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casacpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/casacpp/package.nix b/pkgs/by-name/ca/casacpp/package.nix
index 26495a1573e6..f2115df084ec 100644
--- a/pkgs/by-name/ca/casacpp/package.nix
+++ b/pkgs/by-name/ca/casacpp/package.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i '/execute_process(COMMAND/,/OUTPUT_VARIABLE CASACPP_VERSION)/c\set(CASACPP_VERSION "${finalAttrs.version}")' CMakeLists.txt
     sed -i 's/string(REGEX MATCH.*CASACPP_VERSION)//' CMakeLists.txt
     substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(CMAKE_CXX_STANDARD 17)' 'set(CMAKE_CXX_STANDARD 20)' \
       --replace-fail \
         'find_package(gRPC QUIET)' \
         'set(gRPC_FOUND 0)'
