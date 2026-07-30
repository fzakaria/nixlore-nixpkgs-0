From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scipp: 26.3.1 -> 26.7.0
Date: Thu, 30 Jul 2026 14:59:59 +0000
Message-ID: <547423.patch.8e1c8884222f@nixpkgs.nixlore.dev>
In-Reply-To: <547423@nixpkgs.nixlore.dev>
References: <547423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547423/commits/8e1c8884222f9d7006bf2bfcc66b696a55936b7a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scipp/Scipp/compare/26.3.1...26.7.0
---
 .../python-modules/scipp/default.nix          | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
index e4aa6780b342..d754d4e3b90c 100644
--- a/pkgs/development/python-modules/scipp/default.nix
+++ b/pkgs/development/python-modules/scipp/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
 
   # build-system
   scikit-build-core,
@@ -40,30 +39,16 @@
 
 buildPythonPackage rec {
   pname = "scipp";
-  version = "26.3.1";
+  version = "26.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "Scipp";
     tag = version;
-    hash = "sha256-Jbp7dOEAnXe9kBcYt35iC01i6FnZkFY5n9okGCeuuL4=";
+    hash = "sha256-0IkLdkkqCw8qUKIh/ch9x1rbhKvAJAkjBSIz9y/GwSU=";
   };
 
-  patches = [
-    # Fixes pytest deprecation failure:
-    # https://github.com/scipp/scipp/pull/3907
-    (fetchpatch {
-      url = "https://github.com/scipp/scipp/commit/b3ad0c15e565737595f405b1d7bd1258b7bed422.patch";
-      hash = "sha256-zxcZzuZMdm9WUKXPc8q2KkB+nCS8j+jZjfZAnLiGv6c=";
-    })
-    # Fixes Numpy related issue observed in tests:
-    # https://github.com/scipp/scipp/pull/3920
-    (fetchpatch {
-      url = "https://github.com/scipp/scipp/commit/217b3baaf0696b12e39511d51a5d5270722ec48a.patch";
-      hash = "sha256-jVzayIkJq93nwtmbpDQ5kcirtpLZqua6KRXY/eN3fQg=";
-    })
-  ];
   env = {
     SKIP_REMOTE_SOURCES = "true";
   };
