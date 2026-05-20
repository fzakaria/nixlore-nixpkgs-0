From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linbox: fix blas linking
Date: Wed, 20 May 2026 20:58:10 +0000
Message-ID: <522378.patch.5927e0ba2dc6@nixpkgs.nixlore.dev>
In-Reply-To: <522378@nixpkgs.nixlore.dev>
References: <522378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522378/commits/5927e0ba2dc63fa18b4596e0b4e276d5ea51b6fd
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linbox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linbox/package.nix b/pkgs/by-name/li/linbox/package.nix
index 472aaa3f75c2..7e595977735b 100644
--- a/pkgs/by-name/li/linbox/package.nix
+++ b/pkgs/by-name/li/linbox/package.nix
@@ -37,8 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-blas-libs=-lblas"
     "--without-archnative"
+    "LIBS=-lblas"
   ]
   ++ lib.optionals stdenv.hostPlatform.isx86_64 [
     # disable SIMD instructions (which are enabled *when available* by default)
