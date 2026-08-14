From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imv: patch shebangs in bin/imv and bin/imv-dir
Date: Fri, 14 Aug 2026 17:25:52 +0000
Message-ID: <552715.patch.401e4a008c90@nixpkgs.nixlore.dev>
In-Reply-To: <552715@nixpkgs.nixlore.dev>
References: <552715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552715/commits/401e4a008c90e2df06f13d3cc6a224849f44b7fe
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes them self-contained
---
 pkgs/by-name/im/imv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index d4f29d00972e..a662367a881d 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -45,6 +45,7 @@
   libnsbmp,
   libwebp,
   qoi,
+  bashNonInteractive,
 }:
 
 let
@@ -126,6 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     pango
     inih
+    bashNonInteractive
   ]
   ++ windowSystems."${withWindowSystem}"
   ++ map (b: backends."${b}") withBackends;
