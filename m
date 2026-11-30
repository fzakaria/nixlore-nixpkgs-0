From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodplug: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 16:31:27 +0000
Message-ID: <595655.patch.6224018c01b6@nixpkgs.nixlore.dev>
In-Reply-To: <595655@nixpkgs.nixlore.dev>
References: <595655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595655/commits/6224018c01b6dd9d728ef9a8c5730938957b2224
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libmodplug/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libmodplug/package.nix b/pkgs/by-name/li/libmodplug/package.nix
index f3c0423fa970..2d41874e835a 100644
--- a/pkgs/by-name/li/libmodplug/package.nix
+++ b/pkgs/by-name/li/libmodplug/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   file,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,11 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
        --replace /usr/bin/file ${file}/bin/file
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "MOD playing library";
     homepage = "https://modplug-xmms.sourceforge.net/";
     license = lib.licenses.publicDomain;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ raskin ];
+    pkgConfigModules = [ "libmodplug" ];
   };
 })
