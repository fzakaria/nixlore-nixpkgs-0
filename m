From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mldonkey: fix build with gcc 15
Date: Wed, 18 Feb 2026 05:35:00 +0000
Message-ID: <491637.patch.58c7bf780320@nixpkgs.nixlore.dev>
In-Reply-To: <491637@nixpkgs.nixlore.dev>
References: <491637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491637/commits/58c7bf78032064e40e2cece510cac2fb90fe0b25
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/mldonkey/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
index b9cba535c37a..d4f16899ccf5 100644
--- a/pkgs/applications/networking/p2p/mldonkey/default.nix
+++ b/pkgs/applications/networking/p2p/mldonkey/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   '';
 
   env = {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -std=gnu11";
   }
   # https://github.com/ygrek/mldonkey/issues/117
   // lib.optionalAttrs stdenv.cc.isClang {
