From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotconf: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 15:51:12 +0000
Message-ID: <595629.patch.344ea198f96f@nixpkgs.nixlore.dev>
In-Reply-To: <595629@nixpkgs.nixlore.dev>
References: <595629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595629/commits/344ea198f96ffd9efc338765222c7e585bba3feb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/do/dotconf/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dotconf/package.nix b/pkgs/by-name/do/dotconf/package.nix
index 7b91d2c44171..ecd6a8686a42 100644
--- a/pkgs/by-name/do/dotconf/package.nix
+++ b/pkgs/by-name/do/dotconf/package.nix
@@ -3,6 +3,7 @@
   lib,
   stdenv,
   autoreconfHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -12,17 +13,23 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "williamh";
     repo = "dotconf";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-6Du26Ffz08DLGg6uIiPi8Sgjf691MM2kn0qXe3oFeTw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6Du26Ffz08DLGg6uIiPi8Sgjf691MM2kn0qXe3oFeTw=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Configuration parser library";
     maintainers = with lib.maintainers; [ pSub ];
     homepage = "https://github.com/williamh/dotconf";
     license = lib.licenses.lgpl21Plus;
     platforms = with lib.platforms; unix;
+    pkgConfigModules = [ "dotconf" ];
   };
 })
