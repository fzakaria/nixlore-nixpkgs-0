From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] quartus-prime: remove libpng12 pin
Date: Fri, 23 Oct 2026 15:32:37 +0000
Message-ID: <577920.patch.7481a80324cb@nixpkgs.nixlore.dev>
In-Reply-To: <577920@nixpkgs.nixlore.dev>
References: <577920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577920/commits/7481a80324cbc69c2a48111027fa39cc4083c413
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pin is almost certainly not necessary. See also comments with existing package maintainers [1,2].

[1] https://github.com/NixOS/nixpkgs/pull/546323#discussion_r4357847064
[2] https://github.com/NixOS/nixpkgs/pull/575988#issuecomment-6365207680
---
 pkgs/by-name/qu/quartus-prime-lite/package.nix | 17 +----------------
 1 file changed, 1 insertion(+), 16 deletions(-)

diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 890e1da50375..758d6fd25f1f 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -95,22 +95,7 @@ buildFHSEnv (finalAttrs: {
 
   # these libs are installed as 64 bit, plus as 32 bit when multiArch is true
   multiPkgs =
-    pkgs:
-    with pkgs;
-    let
-      # NOTE: Not using `pkgs.extend` here on purpose: `pkgs` here is
-      # `pkgsi686Linux`, a spliced package set (see the "splicing code does not
-      # handle `pkgsi686Linux` well" comment in buildFHSEnv.nix), and `.extend`
-      # rebuilds the whole fixed point instead of overriding a single
-      # derivation. That drops the splice, so every package pulled from this
-      # set below (not just the ones touching `libpng`) ends up rebuilt from an
-      # independent, non-spliced i686 bootstrap instead of sharing store paths
-      # with the rest of the closure.
-      freetype = pkgs.freetype.override { libpng = libpng12; };
-      fontconfig = pkgs.fontconfig.override { inherit freetype; };
-      libxft = pkgs.libxft.override { inherit freetype fontconfig; };
-    in
-    [
+    pkgs: with pkgs; [
       # questa requirements
       libxml2
       ncurses5
