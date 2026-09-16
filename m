From: "jel" <git@jel.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] xkcd-font: 2017-08-24 -> 2026.2
Date: Wed, 16 Sep 2026 23:00:34 +0000
Message-ID: <564045.patch.7617a09a6f8c@nixpkgs.nixlore.dev>
In-Reply-To: <564045@nixpkgs.nixlore.dev>
References: <564045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564045/commits/7617a09a6f8c5cecad4d3942ecf39c0ceb18f8a9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xk/xkcd-font/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xk/xkcd-font/package.nix b/pkgs/by-name/xk/xkcd-font/package.nix
index 649cdbbb6794..b587a15233a2 100644
--- a/pkgs/by-name/xk/xkcd-font/package.nix
+++ b/pkgs/by-name/xk/xkcd-font/package.nix
@@ -5,15 +5,15 @@
   installFonts,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xkcd-font";
-  version = "0-unstable-2017-08-24";
+  version = "2026.2";
 
   src = fetchFromGitHub {
     owner = "ipython";
     repo = "xkcd-font";
-    rev = "5632fde618845dba5c22f14adc7b52bf6c52d46d";
-    hash = "sha256-1DgSx2L+OpXuPVSXbbl/hcZUyBK9ikPyGWuk6wNzlwc=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IRDwdrlktO/uda3etrv5fpsF6gd+AFAXmRz/X7U5CeA=";
   };
 
   preInstall = "rm xkcd/build/xkcd.otf";
@@ -32,4 +32,4 @@ stdenvNoCC.mkDerivation {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ pancaek ];
   };
-}
+})
