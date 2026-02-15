From: "Klaus T. Aehlig" <aehlig@linta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] justbuild: 1.6.3 -> 1.6.4
Date: Sun, 15 Feb 2026 13:46:07 +0000
Message-ID: <490670.patch.7a18f69d4fe0@nixpkgs.nixlore.dev>
In-Reply-To: <490670@nixpkgs.nixlore.dev>
References: <490670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490670/commits/7a18f69d4fe04418d6be399084cb7191fd1ea500
X-GitHub-Login: aehlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/justbuild/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
index 8a488ce96be6..2758556027a4 100644
--- a/pkgs/by-name/ju/justbuild/package.nix
+++ b/pkgs/by-name/ju/justbuild/package.nix
@@ -34,13 +34,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "justbuild";
-  version = "1.6.3";
+  version = "1.6.4";
 
   src = fetchFromGitHub {
     owner = "just-buildsystem";
     repo = "justbuild";
     tag = "v${version}";
-    hash = "sha256-ZTwe6S0AH1yQt5mABtIeWuMbiVSKeOZWMFI26fthLsM=";
+    hash = "sha256-WJg6zDgDKJjxbR7fdFUY6f2uNHntYPZT8lIt2kAJqAo=";
   };
 
   bazelapi = fetchurl {
@@ -53,14 +53,6 @@ stdenv.mkDerivation rec {
     hash = "sha256:1r33jj8yipxjgiarddcxr1yc5kmn98rwrjl9qxfx0fzn1bsg04q5";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "blob-tree-add-hash.patch";
-      url = "https://github.com/just-buildsystem/justbuild/commit/c54a46de7df0c6b26b7d8f4a10d380103da634fb.patch?full_index=1";
-      hash = "sha256-hAi4YJmNAwfSl2SWjVCWBhk7VbQeNN1JhmHS9dy2GdU=";
-    })
-  ];
-
   nativeBuildInputs = [
     # Tools for the bootstrap process
     jq
