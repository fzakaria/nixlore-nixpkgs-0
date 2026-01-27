From: "aware70" <7832566+aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supercell-wx: fix build with gcc14 pin
Date: Tue, 27 Jan 2026 01:36:59 +0000
Message-ID: <484252.patch.f22e017b17a1@nixpkgs.nixlore.dev>
In-Reply-To: <484252@nixpkgs.nixlore.dev>
References: <484252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484252/commits/f22e017b17a10c3d90cd1a7e5d0f429673930e6d
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/supercell-wx/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 1f4f94076ee6..34e274c8c2c0 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  gcc14Stdenv,
   fetchFromGitHub,
   replaceVars,
   tracy,
@@ -33,6 +34,8 @@
   zlib,
 }:
 let
+  buildStdenv = if stdenv.cc.isGNU then gcc14Stdenv else stdenv;
+
   gtestSkip = [
     # Skip tests requiring network access
     "AwsLevel*DataProvider.FindKeyFixed"
@@ -54,7 +57,7 @@ let
     "MarkerModelTest.*"
   ];
 in
-stdenv.mkDerivation (finalAttrs: {
+buildStdenv.mkDerivation (finalAttrs: {
   pname = "supercell-wx";
   version = "0.5.3";
 
