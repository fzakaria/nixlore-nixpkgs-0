From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vzvm: ensure the build respects deployment target
Date: Sat, 28 Nov 2026 04:03:05 +0000
Message-ID: <594445.patch.dea8f08cd16b@nixpkgs.nixlore.dev>
In-Reply-To: <594445@nixpkgs.nixlore.dev>
References: <594445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594445/commits/dea8f08cd16b8316ba112fcd8f6fe09aca06e328
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `-platform_version` to the linker correctly sets the metadata,
but using `-target` is necessary to ensure that availability checks are
implemented and enforced by the Swift compiler.
---
 pkgs/by-name/vz/vzvm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vz/vzvm/package.nix b/pkgs/by-name/vz/vzvm/package.nix
index b08409ea921a..7899ab158c49 100644
--- a/pkgs/by-name/vz/vzvm/package.nix
+++ b/pkgs/by-name/vz/vzvm/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    swiftc -O -o vzvm Sources/vzvm/*.swift
+    swiftc -target ${stdenv.hostPlatform.swift.triple} -O -o vzvm Sources/vzvm/*.swift
 
     runHook postBuild
   '';
