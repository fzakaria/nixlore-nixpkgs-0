From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] Revert "gst_all_1.gst-plugins-bad: only set NIX_CLAGS_LINK on darwin"
Date: Sat, 01 Aug 2026 11:11:18 +0000
Message-ID: <548043.patch.2698646a86aa@nixpkgs.nixlore.dev>
In-Reply-To: <548043@nixpkgs.nixlore.dev>
References: <548043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548043/commits/2698646a86aa3c5a33f4718baa472559d8d35554
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3aa415b2f4736271edd90b696054a4c179d189c3.
---
 pkgs/development/libraries/gstreamer/bad/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
index 46b703ddfd34..743c769e2047 100644
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/bad/default.nix
@@ -415,7 +415,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "format" ];
 
   # TODO: Clean up on `staging`.
-  env.NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isDarwin "-fuse-ld=lld";
+  env.NIX_CFLAGS_LINK = "-fuse-ld=lld";
 
   doCheck = false; # fails 20 out of 58 tests, expensive
 
