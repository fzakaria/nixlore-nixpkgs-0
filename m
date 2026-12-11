From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] groovy: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:08:37 +0000
Message-ID: <600690.patch.5e8f658f7ae4@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690/commits/5e8f658f7ae4fe1490010367d4da9d51938b8794
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/groovy/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gr/groovy/package.nix b/pkgs/by-name/gr/groovy/package.nix
index c78776915a53..0bc9e10b0319 100644
--- a/pkgs/by-name/gr/groovy/package.nix
+++ b/pkgs/by-name/gr/groovy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   unzip,
   which,
   makeWrapper,
@@ -22,6 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VKsah38B2i7RbtQ8Hteo1sNrEicUxpWXEnAOiebv3nw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     unzip
@@ -29,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
   ];
 
+  # Shebangs of startGroovy and the groovy scripts
+  buildInputs = [ bashNonInteractive ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "groovy";
