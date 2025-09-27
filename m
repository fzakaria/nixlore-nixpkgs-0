From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hm: fix build with newer clang
Date: Sat, 27 Sep 2025 09:14:12 +0000
Message-ID: <446587.patch.817d2f574ec9@nixpkgs.nixlore.dev>
In-Reply-To: <446587@nixpkgs.nixlore.dev>
References: <446587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446587/commits/817d2f574ec96f97c6047d648c97e0dd3552a7a9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hm/hm/package.nix b/pkgs/by-name/hm/hm/package.nix
index 4870331c1100..fc3f01a56a66 100644
--- a/pkgs/by-name/hm/hm/package.nix
+++ b/pkgs/by-name/hm/hm/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals stdenv.cc.isClang [
       "-Wno-error=bitwise-instead-of-logical"
       "-Wno-error=missing-braces"
+      "-Wno-error=nontrivial-memcall"
     ]
   );
 
