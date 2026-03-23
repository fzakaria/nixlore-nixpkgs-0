From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rarcrack: fix build
Date: Mon, 23 Mar 2026 12:38:59 +0000
Message-ID: <502582.patch.6f8a52bd0f85@nixpkgs.nixlore.dev>
In-Reply-To: <502582@nixpkgs.nixlore.dev>
References: <502582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502582/commits/6f8a52bd0f851b377b548a648bcaae3d0e7ddb3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rarcrack/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/rarcrack/package.nix b/pkgs/by-name/ra/rarcrack/package.nix
index 655abf31b7ea..c2d9d940098e 100644
--- a/pkgs/by-name/ra/rarcrack/package.nix
+++ b/pkgs/by-name/ra/rarcrack/package.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation {
     substituteInPlace rarcrack.c --replace "file -i" "${file}/bin/file -i"
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   preInstall = ''
     mkdir -p $out/bin
   '';
