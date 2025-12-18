From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgsStatic.libblake3: disable oneTBB feature
Date: Thu, 18 Dec 2025 00:34:14 +0000
Message-ID: <471845.patch.79269111ec1c@nixpkgs.nixlore.dev>
In-Reply-To: <471845@nixpkgs.nixlore.dev>
References: <471845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471845/commits/79269111ec1ca22ea23da70d4b33695ecba9f76a
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oneTBB does not support static builds
---
 pkgs/by-name/li/libblake3/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
index e9aa97718628..a55c166df6a0 100644
--- a/pkgs/by-name/li/libblake3/package.nix
+++ b/pkgs/by-name/li/libblake3/package.nix
@@ -6,7 +6,8 @@
   fetchpatch,
   onetbb,
 
-  useTBB ? true,
+  # TBB doesn't support being built static
+  useTBB ? !stdenv.hostPlatform.isStatic,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
