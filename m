From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphviz: build Quartz plugin on Darwin
Date: Sat, 11 Jul 2026 15:57:21 +0000
Message-ID: <540793.patch.bb507abce1fc@nixpkgs.nixlore.dev>
In-Reply-To: <540793@nixpkgs.nixlore.dev>
References: <540793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540793/commits/bb507abce1fc804bcf882b05f5f82393451c59a8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #540792
---
 pkgs/by-name/gr/graphviz/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/graphviz/package.nix b/pkgs/by-name/gr/graphviz/package.nix
index f5686e0274d3..ac0a9723672b 100644
--- a/pkgs/by-name/gr/graphviz/package.nix
+++ b/pkgs/by-name/gr/graphviz/package.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-ltdl-lib=${libtool.lib}/lib"
     "--with-ltdl-include=${libtool}/include"
     (lib.withFeature withXorg "x")
+    (lib.withFeature stdenv.hostPlatform.isDarwin "quartz")
   ];
 
   enableParallelBuilding = true;
