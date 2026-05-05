From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecl: 26.3.27 -> 26.5.5
Date: Tue, 05 May 2026 11:06:38 +0000
Message-ID: <516817.patch.8135c22b3352@nixpkgs.nixlore.dev>
In-Reply-To: <516817@nixpkgs.nixlore.dev>
References: <516817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516817/commits/8135c22b335279ea6c2e5230d22afe618d911f59
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://ecl.common-lisp.dev/posts/ECL-2655-release.html
---
 pkgs/development/compilers/ecl/default.nix | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/compilers/ecl/default.nix b/pkgs/development/compilers/ecl/default.nix
index 12f086072b2a..e1abbcf34c4c 100644
--- a/pkgs/development/compilers/ecl/default.nix
+++ b/pkgs/development/compilers/ecl/default.nix
@@ -24,30 +24,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "ecl";
-  version = "26.3.27";
+  version = "26.5.5";
 
   src = fetchurl {
     url = "https://common-lisp.net/project/ecl/static/files/release/ecl-${version}.tgz";
-    hash = "sha256-QW1XB78R0rPY0z1nkUGaeG5MxZrAzD7FBe5ZtRqfXJo=";
+    hash = "sha256-oBpbzajFtz5Z3aNJT9E+X+xdtqodrXgsPMO7V/FjNDU=";
   };
 
-  patches = [
-    # https://gitlab.com/embeddable-common-lisp/ecl/-/merge_requests/370
-    (fetchpatch {
-      name = "allocate-first_env-dynamically.patch";
-      url = "https://gitlab.com/embeddable-common-lisp/ecl/-/commit/61a14dfc6681f674ae5673856c0749fdf4af6564.patch";
-      hash = "sha256-DOn0mtlW1Bl59LxqEQiE90ZJlXDSbTbxL0s8NNL882o=";
-      includes = [ "src/c/main.d" ];
-    })
-
-    # https://gitlab.com/embeddable-common-lisp/ecl/-/work_items/838
-    (fetchpatch {
-      name = "clang-miscompilation.patch";
-      url = "https://gitlab.com/embeddable-common-lisp/ecl/-/commit/d39cc449f770c52cc4c8b297cf600d7bd53d172a.patch";
-      hash = "sha256-C+zVjAY/+hQ4Te62DQxIQsHu0AqewygmSEQpcmrA5EU=";
-    })
-  ];
-
   nativeBuildInputs = [
     libtool
     autoconf
