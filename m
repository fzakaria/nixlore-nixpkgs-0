From: "Anton Tayanovskyy" <anton.tayanovskyy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfaketime: fix darwin builds
Date: Sat, 01 Aug 2026 04:08:25 +0000
Message-ID: <547961.patch.5ab55c938baa@nixpkgs.nixlore.dev>
In-Reply-To: <547961@nixpkgs.nixlore.dev>
References: <547961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547961/commits/5ab55c938baafb93343ad38bd0a1dd518edc072c
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the patches does fails to apply during darwin builds because these builds use an older version of
the library. This fix makes the patch conditionally apply to non-darwin builds only.
---
 pkgs/by-name/li/libfaketime/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
index 7bbd192325aa..1e9667b83fba 100644
--- a/pkgs/by-name/li/libfaketime/package.nix
+++ b/pkgs/by-name/li/libfaketime/package.nix
@@ -34,7 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./nix-store-date.patch
-
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     # GCC 16's unused variable analysis is more advanced than previous
     # versions, and detects that these variables are unused.
     # https://github.com/wolfcw/libfaketime/pull/528
