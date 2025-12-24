From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libLAS: fix build with gcc 15
Date: Wed, 24 Dec 2025 13:04:06 +0000
Message-ID: <473850.patch.f1d5423283cf@nixpkgs.nixlore.dev>
In-Reply-To: <473850@nixpkgs.nixlore.dev>
References: <473850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473850/commits/f1d5423283cf3f099a04d7c1f06b9b085fd23287
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libLAS/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libLAS/package.nix b/pkgs/by-name/li/libLAS/package.nix
index 749125043f06..0f61c70c5f7a 100644
--- a/pkgs/by-name/li/libLAS/package.nix
+++ b/pkgs/by-name/li/libLAS/package.nix
@@ -54,6 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/libLAS/libLAS/commit/be77a75f475ec8d59c0dae1c3c896289bcb5a287.patch";
       hash = "sha256-5XDexk3IW7s2/G27GXkWp7cw1WZyQLMk/lTpfOM6PM0=";
     })
+    (fetchpatch {
+      name = "fix-gcc15.patch";
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/liblas/-/raw/1.8.1.r128+gded46373-17/liblas-gcc15.patch";
+      hash = "sha256-cOm5ElnR2mK+ofU0F4xzYTkFa3Oq8r/WSm4qo45vkt8=";
+    })
   ];
 
   # Disable setting of C++98 standard which was dropped in boost 1.84.0
