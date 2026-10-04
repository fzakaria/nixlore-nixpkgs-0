From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwbxml: modernize
Date: Sun, 04 Oct 2026 04:06:19 +0000
Message-ID: <570048.patch.7e95ea2bb49a@nixpkgs.nixlore.dev>
In-Reply-To: <570048@nixpkgs.nixlore.dev>
References: <570048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570048/commits/7e95ea2bb49a83efd9b0c56068fd2df2835134f3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libwbxml/package.nix | 32 ++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libwbxml/package.nix b/pkgs/by-name/li/libwbxml/package.nix
index 249deb4c5d01..bd4b03479ad4 100644
--- a/pkgs/by-name/li/libwbxml/package.nix
+++ b/pkgs/by-name/li/libwbxml/package.nix
@@ -5,32 +5,52 @@
   cmake,
   expat,
   check,
+  perl,
   pkg-config,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libwbxml";
   version = "0.11.10";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "libwbxml";
     repo = "libwbxml";
-    rev = "${pname}-${version}";
-    sha256 = "sha256-yy8+CyNKXuttCmxRxH/XptIloDklto4f5Zg0vnwnneY=";
+    tag = "libwbxml-${finalAttrs.version}";
+    hash = "sha256-yy8+CyNKXuttCmxRxH/XptIloDklto4f5Zg0vnwnneY=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
-    check
   ];
-  buildInputs = [ expat ];
+  propagatedBuildInputs = [ expat ];
+
+  nativeCheckInputs = [ perl ];
+  checkInputs = [ check ];
+  doCheck = true;
+
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "libwbxml2" ];
+      package = finalAttrs.finalPackage;
+    };
+  };
 
   meta = {
     homepage = "https://github.com/libwbxml/libwbxml";
+    changelog = "https://github.com/libwbxml/libwbxml/releases/tag/${finalAttrs.src.tag}";
     description = "WBXML Library (aka libwbxml) contains a library and its associated tools to Parse, Encode and Handle WBXML documents";
     maintainers = with lib.maintainers; [ mh ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libwbxml2" ];
     license = lib.licenses.lgpl21Plus;
   };
-}
+})
