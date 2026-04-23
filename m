From: =?utf-8?q?=E5=B1=B1=E4=B8=8B?= <git@yamashit.ax>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kakasi: fix Darwin build by setting `-std=gnu17`
Date: Thu, 23 Apr 2026 22:40:02 +0000
Message-ID: <512935.patch.d693e6d10c04@nixpkgs.nixlore.dev>
In-Reply-To: <512935@nixpkgs.nixlore.dev>
References: <512935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512935/commits/d693e6d10c04f13ef18531b003d72d8c4e2b0c8e
X-GitHub-Login: yamashitax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kakasi/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kakasi/package.nix b/pkgs/by-name/ka/kakasi/package.nix
index 9d6d8d0b3244..f68d277afc56 100644
--- a/pkgs/by-name/ka/kakasi/package.nix
+++ b/pkgs/by-name/ka/kakasi/package.nix
@@ -27,9 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
-  env = lib.optionalAttrs (!stdenv.cc.isClang) {
-    NIX_CFLAGS_COMPILE = "-std=gnu17";
-  };
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
 
   postPatch = ''
     for a in tests/kakasi-* ; do
