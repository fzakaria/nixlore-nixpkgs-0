From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vo-aacenc: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 16:15:23 +0000
Message-ID: <595645.patch.0e250c47e029@nixpkgs.nixlore.dev>
In-Reply-To: <595645@nixpkgs.nixlore.dev>
References: <595645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595645/commits/0e250c47e029a3c27d262c44c8caf84cf590902f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/vo/vo-aacenc/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vo/vo-aacenc/package.nix b/pkgs/by-name/vo/vo-aacenc/package.nix
index 38faad894eb3..7e08cb877e9f 100644
--- a/pkgs/by-name/vo/vo-aacenc/package.nix
+++ b/pkgs/by-name/vo/vo-aacenc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -10,14 +11,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/opencore-amr/fdk-aac/vo-aacenc-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-5Rp0d6NZ8Y33xPgtGV2rThTnQUy9SM95zBlfxEaFDzY=";
+    hash = "sha256-5Rp0d6NZ8Y33xPgtGV2rThTnQUy9SM95zBlfxEaFDzY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "VisualOn AAC encoder library";
     homepage = "https://sourceforge.net/projects/opencore-amr/";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.baloo ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "vo-aacenc" ];
   };
 })
