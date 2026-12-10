From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cvc5: use mold instead of ld.gold
Date: Thu, 10 Dec 2026 09:41:45 +0000
Message-ID: <600258.patch.eed87f114100@nixpkgs.nixlore.dev>
In-Reply-To: <600258@nixpkgs.nixlore.dev>
References: <600258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600258/commits/eed87f1141001471de9d8fc2b12cd4388ee780da
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cvc5 prefers the mold linker to ld.gold, and GNU gold is deprecated.
---
 pkgs/by-name/cv/cvc5/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
index e1fd2539f4b4..3882e93b9794 100644
--- a/pkgs/by-name/cv/cvc5/package.nix
+++ b/pkgs/by-name/cv/cvc5/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   cmake,
   flex,
+  mold,
   cadical,
   cadical' ? cadical.override { version = "2.1.3"; },
   symfpu,
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     cmake
     flex
+    mold
     (python3.withPackages (
       ps: with ps; [
         pyparsing
