From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makeInitrd{,NG}: fix lz4 executable path
Date: Mon, 22 Jun 2026 09:56:55 +0000
Message-ID: <534198.patch.c13a446bc056@nixpkgs.nixlore.dev>
In-Reply-To: <534198@nixpkgs.nixlore.dev>
References: <534198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534198/commits/c13a446bc0563c622e478996aef5cd7466bf3278
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.lz4 has "dev" listed first in its outputs, so the substituted
executable path didn't exist.
---
 pkgs/build-support/kernel/initrd-compressor-meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/initrd-compressor-meta.nix b/pkgs/build-support/kernel/initrd-compressor-meta.nix
index 728b9291627f..c09f62a75b7d 100644
--- a/pkgs/build-support/kernel/initrd-compressor-meta.nix
+++ b/pkgs/build-support/kernel/initrd-compressor-meta.nix
@@ -29,7 +29,7 @@ rec {
     extension = ".lzma";
   };
   lz4 = {
-    executable = pkgs: "${pkgs.lz4}/bin/lz4";
+    executable = pkgs: pkgs.lib.getExe pkgs.lz4;
     defaultArgs = [ "-l" ];
     extension = ".lz4";
   };
