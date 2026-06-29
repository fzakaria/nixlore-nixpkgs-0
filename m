From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcs3: add cmake flag to not build shared libs
Date: Mon, 29 Jun 2026 23:01:41 +0000
Message-ID: <536831.patch.fdb5350b6331@nixpkgs.nixlore.dev>
In-Reply-To: <536831@nixpkgs.nixlore.dev>
References: <536831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536831/commits/fdb5350b63314bf400f85f998af92b5a7d59362a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 88261e706fc9c551b82c4131f1649b682b3dd057)
---
 pkgs/by-name/rp/rpcs3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index b5d5c085f865..b4518e0a27b6 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" false)
     (lib.cmakeBool "USE_SYSTEM_ZLIB" true)
     (lib.cmakeBool "USE_SYSTEM_LIBUSB" true)
     (lib.cmakeBool "USE_SYSTEM_LIBPNG" true)
