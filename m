From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] various: remove references to NIX_BUILD_HOOK
Date: Tue, 10 Nov 2026 14:02:52 +0000
Message-ID: <586103.patch.e9995e223b7f@nixpkgs.nixlore.dev>
In-Reply-To: <586103@nixpkgs.nixlore.dev>
References: <586103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586103/commits/e9995e223b7f205d479471ce18e8cc559b8d7ed8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It hasn't been a thing for a very long time (dropped circa 2.0).

(cherry picked from commit 35fc7692766c5913165b1c757338166744daf334)
---
 lib/path/tests/default.nix                      | 1 -
 lib/tests/test-with-nix.nix                     | 1 -
 pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix | 1 -
 3 files changed, 3 deletions(-)

diff --git a/lib/path/tests/default.nix b/lib/path/tests/default.nix
index 43682cb0e742..26f4a300425f 100644
--- a/lib/path/tests/default.nix
+++ b/lib/path/tests/default.nix
@@ -27,7 +27,6 @@ pkgs.runCommand "lib-path-tests"
   ''
     # Needed to make Nix evaluation work
     export TEST_ROOT=$(pwd)/test-tmp
-    export NIX_BUILD_HOOK=
     export NIX_CONF_DIR=$TEST_ROOT/etc
     export NIX_LOCALSTATE_DIR=$TEST_ROOT/var
     export NIX_LOG_DIR=$TEST_ROOT/var/log/nix
diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
index 19a62ffedbe8..230dfcfcf47a 100644
--- a/lib/tests/test-with-nix.nix
+++ b/lib/tests/test-with-nix.nix
@@ -34,7 +34,6 @@ pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
     datadir="${nix}/share"
     export TEST_ROOT=$(pwd)/test-tmp
     export HOME=$(mktemp -d)
-    export NIX_BUILD_HOOK=
     export NIX_CONF_DIR=$TEST_ROOT/etc
     export NIX_LOCALSTATE_DIR=$TEST_ROOT/var
     export NIX_LOG_DIR=$TEST_ROOT/var/log/nix
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix b/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix
index 3408d95d2cdf..660bfe1a8084 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/tests/repl.nix
@@ -47,7 +47,6 @@ runCommand "test-nixos-rebuild-repl"
     export TEST_ROOT=$PWD/test-tmp
 
     # Prepare for running Nix in sandbox
-    export NIX_BUILD_HOOK=
     export NIX_CONF_DIR=$TEST_ROOT/etc
     export NIX_LOCALSTATE_DIR=$TEST_ROOT/var
     export NIX_LOG_DIR=$TEST_ROOT/var/log/nix
