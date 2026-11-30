From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pugixml: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 15:49:25 +0000
Message-ID: <595628.patch.350c493569ac@nixpkgs.nixlore.dev>
In-Reply-To: <595628@nixpkgs.nixlore.dev>
References: <595628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595628/commits/350c493569ac49d689667894dbd300128ddb2bc9
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pu/pugixml/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/pu/pugixml/package.nix b/pkgs/by-name/pu/pugixml/package.nix
index c4e1727cd56c..675fffa21e78 100644
--- a/pkgs/by-name/pu/pugixml/package.nix
+++ b/pkgs/by-name/pu/pugixml/package.nix
@@ -5,6 +5,7 @@
   cmake,
   check,
   validatePkgConfig,
+  testers,
   shared ? false,
 }:
 
@@ -38,11 +39,23 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i -e '/PUGIXML_HAS_LONG_LONG/ s/^\/\///' src/pugiconfig.hpp
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests = {
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
   meta = {
     description = "Light-weight, simple and fast XML parser for C++ with XPath support";
     homepage = "https://pugixml.org";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ pSub ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "pugixml" ];
+    cmakeConfigModules = [ "pugixml" ];
   };
 })
