From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gplates: 2.5 -> 2.5.0-dev3
Date: Fri, 08 May 2026 06:13:46 +0000
Message-ID: <517941.patch.4248d49a7dbb@nixpkgs.nixlore.dev>
In-Reply-To: <517941@nixpkgs.nixlore.dev>
References: <517941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517941/commits/4248d49a7dbb4d532ae8e4a197c31df994a50ace
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gplates/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gp/gplates/package.nix b/pkgs/by-name/gp/gplates/package.nix
index ba6fcc3ff565..c633abc22243 100644
--- a/pkgs/by-name/gp/gplates/package.nix
+++ b/pkgs/by-name/gp/gplates/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   doxygen,
   graphviz,
@@ -36,23 +35,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gplates";
-  version = "2.5";
+  version = "2.5.0-dev3";
 
   src = fetchFromGitHub {
     owner = "GPlates";
     repo = "GPlates";
-    rev = "GPlates-${finalAttrs.version}";
-    hash = "sha256-3fEwm5EKK9RcRbnyUejgwfjdsXaujjZjoMbq/BbVMeM=";
+    rev = "e3ec5a4ee58147d21d8b42050c4c7e78f861f21c";
+    hash = "sha256-/y+fozK6DvoVuS1I1ZdWtRwy+M/XRFyLDWHcUFu2++M=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "qwt-6.3-compile-error-fix.patch";
-      url = "https://github.com/GPlates/GPlates/commit/c4680ebe54f4535909085feacecd66410a91ff98.patch";
-      hash = "sha256-mw5+GLayMrmcSDd1ai+0JTuY3iedHT9u2kx5Dd2wMjg=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     doxygen
