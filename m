From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacity: do not use cmakeFlagsArray
Date: Wed, 18 Nov 2026 16:19:02 +0000
Message-ID: <589982.patch.cafb2e3d7d5f@nixpkgs.nixlore.dev>
In-Reply-To: <589982@nixpkgs.nixlore.dev>
References: <589982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589982/commits/cafb2e3d7d5fa68be88710b6f172c23780622f7b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs we should just use cmakeFlags instead.
---
 pkgs/by-name/au/audacity/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 64097cb8b16c..e9b36a550d68 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preConfigure = ''
-    cmakeFlagsArray+=("-DEXTDEPS_CACHE=$PWD/offline-deps")
+    cmakeFlags+=("-DEXTDEPS_CACHE=$PWD/offline-deps")
   '';
 
   preInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
