From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/25] python2Packages.wcwidth: drop
Date: Wed, 14 Jan 2026 08:37:48 +0000
Message-ID: <479971.patch.11fe3af7590b@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/11fe3af7590b3c5c7d2574b78463cdf74ccd410d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/wcwidth/default.nix       | 27 -------------------
 pkgs/top-level/python2-packages.nix           |  4 +--
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/wcwidth/default.nix

diff --git a/pkgs/development/python2-modules/wcwidth/default.nix b/pkgs/development/python2-modules/wcwidth/default.nix
deleted file mode 100644
index f16622f7a7b0..000000000000
--- a/pkgs/development/python2-modules/wcwidth/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  backports-functools-lru-cache,
-  wcwidth,
-  lib,
-}:
-
-wcwidth.overridePythonAttrs (oldAttrs: {
-  propagatedBuildInputs = oldAttrs.propagatedBuildInputs or [ ] ++ [
-    backports-functools-lru-cache
-  ];
-
-  /**
-    As of version 0.2.13 upstream still supports python2. In the future, this
-    package should be dropped or pinned to the last working version after the
-    final release for python2. See:
-      https://github.com/jquast/wcwidth/pull/117#issuecomment-1946609638
-  */
-  disabled = false;
-
-  meta = oldAttrs.meta // {
-    /**
-      maintainers overridden here for python2; this makes sure that python3
-       maintainers are not blamed for the breakage here.
-    */
-    maintainers = with lib.maintainers; [ bryango ];
-  };
-})
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 41ba19d8799e..eb18d417151c 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -69,9 +69,7 @@ with super;
     doCheck = false; # circular dependency with pytest
   });
 
-  wcwidth = callPackage ../development/python2-modules/wcwidth {
-    inherit wcwidth;
-  };
+  wcwidth = disabled super.wcwitch;
 
   wheel = callPackage ../development/python2-modules/wheel { };
 
