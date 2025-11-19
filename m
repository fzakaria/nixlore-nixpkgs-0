From: "cynicsketch" <cynicsketch.wasp956@silomails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-initrd: Make sure lz4 cli can be found
Date: Wed, 19 Nov 2025 00:19:47 +0000
Message-ID: <463041.patch.25c081245f42@nixpkgs.nixlore.dev>
In-Reply-To: <463041@nixpkgs.nixlore.dev>
References: <463041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463041/commits/25c081245f42c733e34fadb460c1c8f089ae1fb7
X-GitHub-Login: cynicsketch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/initrd-compressor-meta.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/kernel/initrd-compressor-meta.nix b/pkgs/build-support/kernel/initrd-compressor-meta.nix
index 52e009967b50..b57e43f14c17 100644
--- a/pkgs/build-support/kernel/initrd-compressor-meta.nix
+++ b/pkgs/build-support/kernel/initrd-compressor-meta.nix
@@ -33,7 +33,8 @@ rec {
     extension = ".lzma";
   };
   lz4 = {
-    executable = pkgs: "${pkgs.lz4}/bin/lz4";
+    # Specify "out" output instead of default "dev" to ensure lz4 cli is available
+    executable = pkgs: "${pkgs.lz4.out}/bin/lz4";
     defaultArgs = [ "-l" ];
     ubootName = "lz4";
     extension = ".lz4";
