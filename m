From: "Lalit Yalamanchili" <lalit.yalamanchili@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] helium: fix package not building due to lack of sourceRoot
Date: Sat, 20 Sep 2025 09:43:09 +0000
Message-ID: <444577.patch.2f837020e92a@nixpkgs.nixlore.dev>
In-Reply-To: <444577@nixpkgs.nixlore.dev>
References: <444577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444577/commits/2f837020e92a58bb5c5a5b6916dc444a7084a341
X-GitHub-Login: lalityalamanchili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helium/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/he/helium/package.nix b/pkgs/by-name/he/helium/package.nix
index 68956ff774c3..ebee9a2949d1 100644
--- a/pkgs/by-name/he/helium/package.nix
+++ b/pkgs/by-name/he/helium/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   undmg,
+  ...
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "helium";
@@ -28,6 +29,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ undmg ];
 
+  sourceRoot = "Helium.app";
+
   installPhase = ''
     runHook preInstall
 
