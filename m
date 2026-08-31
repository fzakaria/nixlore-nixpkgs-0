From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herqq: fix version, modernize
Date: Mon, 31 Aug 2026 21:53:38 +0000
Message-ID: <558585.patch.5bf45c926742@nixpkgs.nixlore.dev>
In-Reply-To: <558585@nixpkgs.nixlore.dev>
References: <558585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558585/commits/5bf45c9267427906c9fc9bdb9467bf4802259c0e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/herqq/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/he/herqq/package.nix b/pkgs/by-name/he/herqq/package.nix
index 53a832f9fcf0..064bf4b3fa08 100644
--- a/pkgs/by-name/he/herqq/package.nix
+++ b/pkgs/by-name/he/herqq/package.nix
@@ -5,12 +5,16 @@
   libsForQt5,
 }:
 
-stdenv.mkDerivation rec {
-  version = "unstable-20-06-26";
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.1.0-unstable-2020-06-26";
   pname = "herqq";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     libsForQt5.qmake
+    libsForQt5.qtmultimedia
     libsForQt5.wrapQtAppsHook
   ];
 
@@ -24,18 +28,19 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
-  sourceRoot = "${src.name}/herqq";
+  sourceRoot = "${finalAttrs.src.name}/herqq";
   src = fetchFromGitHub {
     owner = "ThomArmax";
     repo = "HUPnP";
     rev = "c8385a8846b52def7058ae3794249d6b566a41fc";
-    sha256 = "FxN/QlLB3sZ6Vn/9VIKNUntX/B4+crQZ7t760pwFqY8=";
+    hash = "sha256-FxN/QlLB3sZ6Vn/9VIKNUntX/B4+crQZ7t760pwFqY8=";
   };
 
   meta = {
-    homepage = "http://herqq.org";
+    homepage = "https://github.com/ThomArmax/HUPnP";
     description = "Software library for building UPnP devices and control points";
     platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Only;
     maintainers = [ ];
   };
-}
+})
