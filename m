From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zix: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 05:49:22 +0000
Message-ID: <595396.patch.c44cd77fe5dc@nixpkgs.nixlore.dev>
In-Reply-To: <595396@nixpkgs.nixlore.dev>
References: <595396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595396/commits/c44cd77fe5dca5aa783353842b219915de04b5bb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/zi/zix/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/zi/zix/package.nix b/pkgs/by-name/zi/zix/package.nix
index 5f9b4b22f4cd..68c0b0e2ff4a 100644
--- a/pkgs/by-name/zi/zix/package.nix
+++ b/pkgs/by-name/zi/zix/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   pkg-config,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,6 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Lightweight C99 portability and data structure library";
     homepage = "https://gitlab.com/drobilla/zix";
@@ -38,5 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ qweered ];
+    pkgConfigModules = [ "zix-0" ];
   };
 })
