From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgsStatic.libblake3: disable oneTBB feature
Date: Fri, 19 Dec 2025 07:28:05 +0000
Message-ID: <472293.patch.4fc823927a28@nixpkgs.nixlore.dev>
In-Reply-To: <472293@nixpkgs.nixlore.dev>
References: <472293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472293/commits/4fc823927a28056f9d6313de2e4b19b26796f558
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oneTBB does not support static builds

(cherry picked from commit 79269111ec1ca22ea23da70d4b33695ecba9f76a)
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
