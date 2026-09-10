From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alan_2: fix build error with gcc 15
Date: Thu, 10 Sep 2026 11:17:23 +0000
Message-ID: <561889.patch.96b444c885c6@nixpkgs.nixlore.dev>
In-Reply-To: <561889@nixpkgs.nixlore.dev>
References: <561889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561889/commits/96b444c885c6a5c1259aef94c5594cdd88c9da1a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alan_2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/alan_2/package.nix b/pkgs/by-name/al/alan_2/package.nix
index fe6530446584..82dbf5005fe5 100644
--- a/pkgs/by-name/al/alan_2/package.nix
+++ b/pkgs/by-name/al/alan_2/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation {
     "-Wno-error=incompatible-pointer-types"
     # smScSema.c:183:10: error: implicit declaration of function 'read'; did you mean 'fread'? [-Wimplicit-function-declaration]
     "-Wno-error=implicit-function-declaration"
+    # Fix build with GCC 15 (defaults to C23) which rejects old-style unprototyped function declarations
+    "-std=gnu17"
   ];
 
   installPhase = ''
