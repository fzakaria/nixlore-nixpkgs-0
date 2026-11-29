From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vzvm: ensure the build respects deployment target
Date: Sun, 29 Nov 2026 16:23:00 +0000
Message-ID: <595107.patch.3e2759239a58@nixpkgs.nixlore.dev>
In-Reply-To: <595107@nixpkgs.nixlore.dev>
References: <595107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595107/commits/3e2759239a58a5b1fd21482d42cd7588cbff2e1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `-platform_version` to the linker correctly sets the metadata,
but using `-target` is necessary to ensure that availability checks are
implemented and enforced by the Swift compiler.

(cherry picked from commit dea8f08cd16b8316ba112fcd8f6fe09aca06e328)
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
