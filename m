From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsMusl.gss: fix build
Date: Sat, 23 Aug 2025 12:56:41 +0000
Message-ID: <436189.patch.2bac98578ce0@nixpkgs.nixlore.dev>
In-Reply-To: <436189@nixpkgs.nixlore.dev>
References: <436189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436189/commits/2bac98578ce0d4f15ca21ec95dc12557fe3c45bf
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gss/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gs/gss/package.nix b/pkgs/by-name/gs/gss/package.nix
index 8c45bf33b43b..d9a1b33061df 100644
--- a/pkgs/by-name/gs/gss/package.nix
+++ b/pkgs/by-name/gs/gss/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optional withShishi shishi;
 
   # ./stdint.h:89:5: error: expected value in expression
-  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+  preConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMusl) ''
     export GNULIBHEADERS_OVERRIDE_WINT_T=0
   '';
 
