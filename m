From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yap: add updateScript
Date: Thu, 28 Aug 2025 00:42:18 +0000
Message-ID: <437730.patch.d85b4f4f4605@nixpkgs.nixlore.dev>
In-Reply-To: <437730@nixpkgs.nixlore.dev>
References: <437730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437730/commits/d85b4f4f4605caa45b1228bdd300e95fa9b79a15
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yap/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ya/yap/package.nix b/pkgs/by-name/ya/yap/package.nix
index e3bc2be60306..eed356f397ab 100644
--- a/pkgs/by-name/ya/yap/package.nix
+++ b/pkgs/by-name/ya/yap/package.nix
@@ -9,6 +9,7 @@
   gmp,
   zlib,
   librdf_raptor2,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
@@ -49,6 +50,8 @@ stdenv.mkDerivation {
   #     libYap.a(pl-buffer.o):/build/yap-6.3.3/H/pl-yap.h:230: first defined here
   env.NIX_CFLAGS_COMPILE = "-fpermissive -fcommon";
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     # linux 32 bit build fails.
     broken =
