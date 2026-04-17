From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pngoptimizer: fix build with gcc15
Date: Fri, 17 Apr 2026 09:23:36 +0000
Message-ID: <510833.patch.03f31c673735@nixpkgs.nixlore.dev>
In-Reply-To: <510833@nixpkgs.nixlore.dev>
References: <510833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510833/commits/03f31c673735a3dea004d7b3a91fd2cced274898
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngoptimizer/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pn/pngoptimizer/package.nix b/pkgs/by-name/pn/pngoptimizer/package.nix
index 8a0e510062a8..c1c4b6c70473 100644
--- a/pkgs/by-name/pn/pngoptimizer/package.nix
+++ b/pkgs/by-name/pn/pngoptimizer/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     "DESTDIR=$(out)"
   ];
 
+  # Fix build with GCC 15
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=old-style-definition";
+
   postInstall = ''
     mv $out/usr/bin $out/bin
     mv $out/usr/share $out/share
