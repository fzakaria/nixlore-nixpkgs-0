From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fileshelter: 6.3.0 -> 6.4.0
Date: Fri, 27 Nov 2026 23:34:14 +0000
Message-ID: <594389.patch.380745e86085@nixpkgs.nixlore.dev>
In-Reply-To: <594389@nixpkgs.nixlore.dev>
References: <594389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594389/commits/380745e860851c8b25123772f4197081e015c348
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the postPatch fixes, upstream now includes them.

Assisted-by: Claude Code
---
 pkgs/by-name/fi/fileshelter/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fi/fileshelter/package.nix b/pkgs/by-name/fi/fileshelter/package.nix
index 6ecbf2734de3..00e43cace349 100644
--- a/pkgs/by-name/fi/fileshelter/package.nix
+++ b/pkgs/by-name/fi/fileshelter/package.nix
@@ -13,24 +13,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fileshelter";
-  version = "6.3.0";
+  version = "6.4.0";
 
   src = fetchFromGitHub {
     owner = "epoupon";
     repo = "fileshelter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M6Asq3FWK7JpiLwxtNfuzeltO7iWxLOZIYg5lwJCByM=";
+    hash = "sha256-wh2M9bWIgQ3b8q4TVAq88LAomjiwNDND1b2FRsiYZng=";
   };
 
-  postPatch = ''
-    sed -i '1i #include <algorithm>' src/fileshelter/ui/ShareCreateFormView.cpp
-
-    # boost 1.89 removed the boost_system stub library
-    substituteInPlace CMakeLists.txt --replace-fail \
-      'find_package(Boost REQUIRED COMPONENTS system program_options)' \
-      'find_package(Boost REQUIRED COMPONENTS program_options)'
-  '';
-
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
