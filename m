From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mldonkey: fix build with gcc 14+
Date: Sat, 21 Feb 2026 19:53:02 +0000
Message-ID: <492852.patch.643702bdafb1@nixpkgs.nixlore.dev>
In-Reply-To: <492852@nixpkgs.nixlore.dev>
References: <492852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492852/commits/643702bdafb17b3b92f15abc20604e84a767824c
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/mldonkey/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
index b9cba535c37a..d32465afcf4a 100644
--- a/pkgs/applications/networking/p2p/mldonkey/default.nix
+++ b/pkgs/applications/networking/p2p/mldonkey/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   '';
 
   env = {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=implicit-int -Wno-error=incompatible-pointer-types -DPROTOTYPES=1";
   }
   # https://github.com/ygrek/mldonkey/issues/117
   // lib.optionalAttrs stdenv.cc.isClang {
