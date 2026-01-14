From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] python2Packages.pyparsing: drop
Date: Wed, 14 Jan 2026 08:37:37 +0000
Message-ID: <479971.patch.a879987ac8d4@nixpkgs.nixlore.dev>
In-Reply-To: <479971@nixpkgs.nixlore.dev>
References: <479971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479971/commits/a879987ac8d4bb9137c37b4efc343a2a86fc9e06
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python2-modules/pyparsing/default.nix     | 49 -------------------
 pkgs/top-level/python2-packages.nix           |  2 +-
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/development/python2-modules/pyparsing/default.nix

diff --git a/pkgs/development/python2-modules/pyparsing/default.nix b/pkgs/development/python2-modules/pyparsing/default.nix
deleted file mode 100644
index 36de6922e72d..000000000000
--- a/pkgs/development/python2-modules/pyparsing/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  buildPythonPackage,
-  fetchFromGitHub,
-  lib,
-
-  # since this is a dependency of pytest, we need to avoid
-  # circular dependencies
-  jinja2,
-  railroad-diagrams,
-}:
-
-let
-  pyparsing = buildPythonPackage rec {
-    pname = "pyparsing";
-    version = "2.4.7";
-    format = "setuptools";
-
-    src = fetchFromGitHub {
-      owner = "pyparsing";
-      repo = pname;
-      rev = "pyparsing_${version}";
-      sha256 = "14pfy80q2flgzjcx8jkracvnxxnr59kjzp3kdm5nh232gk1v6g6h";
-    };
-
-    # circular dependencies if enabled by default
-    doCheck = false;
-    nativeCheckInputs = [
-      jinja2
-      railroad-diagrams
-    ];
-
-    checkPhase = ''
-      python -m unittest
-    '';
-
-    passthru.tests = {
-      check = pyparsing.overridePythonAttrs (_: {
-        doCheck = true;
-      });
-    };
-
-    meta = {
-      homepage = "https://github.com/pyparsing/pyparsing";
-      description = "Alternative approach to creating and executing simple grammars, vs. the traditional lex/yacc approach, or the use of regular expressions";
-      license = lib.licenses.mit;
-    };
-  };
-in
-pyparsing
diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 6bc5a5bbd9a8..a5d6050851f7 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -51,7 +51,7 @@ with super;
     inherit (pkgs.buildPackages) meson;
   };
 
-  pyparsing = callPackage ../development/python2-modules/pyparsing { };
+  pyparsing = disabled super.pyparsing;
 
   pytest = pytest_4;
 
