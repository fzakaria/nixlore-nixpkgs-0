From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] palp: patch shebangs on darwin
Date: Thu, 26 Nov 2026 14:41:51 +0000
Message-ID: <593665.patch.ef8d22b3921b@nixpkgs.nixlore.dev>
In-Reply-To: <593665@nixpkgs.nixlore.dev>
References: <593665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593665/commits/ef8d22b3921b1de430cb645a4b004e71f3e4b97f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e06d67d147923536caf6292b7616f8fb2e122bb6)
---
 pkgs/by-name/pa/palp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/palp/package.nix b/pkgs/by-name/pa/palp/package.nix
index 9f1fd100e7d4..52325208f935 100644
--- a/pkgs/by-name/pa/palp/package.nix
+++ b/pkgs/by-name/pa/palp/package.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace GNUmakefile --replace gcc cc
+    patchShebangs --build tests
   '';
 
   enableParallelBuilding = true;
