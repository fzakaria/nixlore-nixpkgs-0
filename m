From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kermit: fix build with GCC 14+
Date: Mon, 29 Jun 2026 02:42:25 +0000
Message-ID: <536513.patch.753c2274a0a6@nixpkgs.nixlore.dev>
In-Reply-To: <536513@nixpkgs.nixlore.dev>
References: <536513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536513/commits/753c2274a0a6e8cf562b8d713691a11f7b945248
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compile as GNU C89 so K&R declarations (e.g. dosexp) are not treated
as zero-argument prototypes, which breaks the build on newer GCC.

Assisted-by: Grok (Grok 4.3)
---
 pkgs/by-name/ke/kermit/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/kermit/package.nix b/pkgs/by-name/ke/kermit/package.nix
index 71f295c4d16c..1b5781283f04 100644
--- a/pkgs/by-name/ke/kermit/package.nix
+++ b/pkgs/by-name/ke/kermit/package.nix
@@ -39,7 +39,8 @@ stdenv.mkDerivation {
     make -f makefile install
   '';
 
-  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-function-declaration -Wno-implicit-int";
+  # Old K&R C sources fail under GCC 14+ default C standard (e.g. dosexp prototypes).
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89 -Wno-implicit-function-declaration -Wno-implicit-int";
 
   meta = {
     homepage = "https://www.kermitproject.org/ck90.html";
