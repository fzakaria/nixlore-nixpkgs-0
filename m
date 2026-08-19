From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hoogleWithPackages: use structuredAttrs instead of passAsFile
Date: Wed, 19 Aug 2026 14:21:59 +0000
Message-ID: <554323.patch.ad3b03594300@nixpkgs.nixlore.dev>
In-Reply-To: <554323@nixpkgs.nixlore.dev>
References: <554323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554323/commits/ad3b035943008b461294c62f4beb4855cff6be0b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hoogle.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
index eb8ecf2d0ea9..51a857b24c49 100644
--- a/pkgs/development/haskell-modules/hoogle.nix
+++ b/pkgs/development/haskell-modules/hoogle.nix
@@ -54,8 +54,6 @@ buildPackages.stdenv.mkDerivation (finalAttrs: {
   # thus probably intend to substitute it.
   allowSubstitutes = true;
 
-  passAsFile = [ "buildCommand" ];
-
   buildCommand = ''
     ${
       let
@@ -123,6 +121,8 @@ buildPackages.stdenv.mkDerivation (finalAttrs: {
     chmod +x $out/bin/hoogle
   '';
 
+  __structuredAttrs = true;
+
   passthru = {
     isHaskellLibrary = false; # for the filter in ./with-packages-wrapper.nix
 
