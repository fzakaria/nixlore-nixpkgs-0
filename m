From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xarray.optional-dependencies.complete: fix the eval
Date: Mon, 29 Dec 2025 20:19:51 +0000
Message-ID: <475144.patch.ed278f6bb2c0@nixpkgs.nixlore.dev>
In-Reply-To: <475144@nixpkgs.nixlore.dev>
References: <475144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475144/commits/ed278f6bb2c0d4350bad685cdc4fefaa39005d8e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix-instantiate -A pypy310Packages.xarray.optional-dependencies.complete
    error:
       … while evaluating a path segment
         at pkgs/development/python-modules/xarray/default.nix:96:27:
           95|     ];
           96|     complete = with self; accel ++ io ++ etc ++ parallel + viz;
             |                           ^
           97|   });

       error: cannot coerce a list to a string: [ «thunk» «thunk» «thunk» «thunk» «thunk» «thunk» «thunk» «thunk» «thunk» «thunk» «13 items elided» ]

This happens because of `+` concat operator instead of `++`.
---
 pkgs/development/python-modules/xarray/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xarray/default.nix b/pkgs/development/python-modules/xarray/default.nix
index 37488c13856c..5b501200dc82 100644
--- a/pkgs/development/python-modules/xarray/default.nix
+++ b/pkgs/development/python-modules/xarray/default.nix
@@ -93,7 +93,7 @@ buildPythonPackage rec {
       # nc-time-axis
       seaborn
     ];
-    complete = with self; accel ++ io ++ etc ++ parallel + viz;
+    complete = with self; accel ++ io ++ etc ++ parallel ++ viz;
   });
 
   nativeCheckInputs = [
