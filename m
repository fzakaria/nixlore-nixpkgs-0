From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/82] krb5: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:10:48 +0000
Message-ID: <557451.patch.1a0a983791e2@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/1a0a983791e26f2ee69a42373f88ca65fb7417f8
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Philip Taron <philip.taron@gmail.com>
---
 pkgs/by-name/kr/krb5/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index 4e97e9867190..9b5b2cc2d628 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -75,7 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
     #     void foo();
     #
     # declaration.
-    NIX_CFLAGS_COMPILE = "-std=gnu17" + lib.optionalString stdenv.hostPlatform.isStatic " -fcommon";
+    NIX_CFLAGS_COMPILE =
+      "-std=gnu17 -Wno-error=discarded-qualifiers"
+      + lib.optionalString stdenv.hostPlatform.isStatic " -fcommon";
   };
 
   configureFlags = [
