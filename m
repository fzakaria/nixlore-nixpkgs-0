From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libeconf: test pkg-config
Date: Sun, 27 Sep 2026 11:45:30 +0000
Message-ID: <567451.patch.b65acf7cfcc5@nixpkgs.nixlore.dev>
In-Reply-To: <567451@nixpkgs.nixlore.dev>
References: <567451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567451/commits/b65acf7cfcc55b0460bdff96a22a2572e2943941
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libeconf/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libeconf/package.nix b/pkgs/by-name/li/libeconf/package.nix
index be4d989e7498..0b47a1df0dde 100644
--- a/pkgs/by-name/li/libeconf/package.nix
+++ b/pkgs/by-name/li/libeconf/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   nix-update-script,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,7 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Enhanced config file parser, which merges config files placed in several locations into one";
@@ -43,5 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ grimmauld ];
     mainProgram = "econftool";
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "libeconf" ];
   };
 })
