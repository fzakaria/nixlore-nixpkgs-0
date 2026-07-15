From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ntirpc: 9.16 -> 10.0
Date: Wed, 15 Jul 2026 21:46:09 +0000
Message-ID: <542377.patch.56f41d3b228e@nixpkgs.nixlore.dev>
In-Reply-To: <542377@nixpkgs.nixlore.dev>
References: <542377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542377/commits/56f41d3b228e45d8431206e461db08aff8397d25
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enable TLS
---
 pkgs/by-name/nt/ntirpc/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntirpc/package.nix b/pkgs/by-name/nt/ntirpc/package.nix
index f7654a9052d8..3eb811cdc7db 100644
--- a/pkgs/by-name/nt/ntirpc/package.nix
+++ b/pkgs/by-name/nt/ntirpc/package.nix
@@ -9,17 +9,18 @@
   libnsl,
   prometheus-cpp-lite,
   rdma-core,
+  openssl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ntirpc";
-  version = "9.16";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "nfs-ganesha";
     repo = "ntirpc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZpjP1ugT9gN3TW7roBfJJBA6Y6FCkaOl31WRoRqPvTU=";
+    hash = "sha256-ZG1YuTBmfkyXn1w9aMZHFbWIAtIeqGiLOxFPPwqCgR4=";
   };
 
   outputs = [
@@ -43,11 +44,13 @@ stdenv.mkDerivation (finalAttrs: {
     libnsl
     prometheus-cpp-lite
     rdma-core
+    openssl
   ];
 
   cmakeFlags = [
     "-DUSE_MONITORING=ON"
     "-DUSE_RPC_RDMA=ON"
+    "-DUSE_TLS=ON"
   ];
 
   postInstall = ''
