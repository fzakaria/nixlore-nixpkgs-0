From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pypy3Packages.zarr.optional-dependencies: fix the eval
Date: Thu, 05 Mar 2026 09:11:04 +0000
Message-ID: <496827.patch.7ae106ff7701@nixpkgs.nixlore.dev>
In-Reply-To: <496827@nixpkgs.nixlore.dev>
References: <496827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496827/commits/7ae106ff770140090ca55e46edd93ca5475cbee6
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the eval fails as:

    $ nix-instantiate -A pypy3Packages.zarr.optional-dependencies
    error:
       … while evaluating the attribute 'docs'
         at pkgs/development/python-modules/zarr/default.nix:126:7:
          125|       ];
          126|       docs = [
             |       ^
          127|         # Doc building

       … while selecting an attribute
         at pkgs/development/python-modules/zarr/default.nix:145:10:
          144|       ++ mkdocs-material.optional-dependencies.imaging
          145|       ++ markdown-exec.optional-dependencies.ansi
             |          ^
          146|       ++ numcodecs.optional-dependencies.msgpack;

       error: expected a set but found null: null
---
 pkgs/development/python-modules/zarr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index b7f738c1d92c..0fe4d1b04da4 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -142,7 +142,7 @@ buildPythonPackage (finalAttrs: {
         #pytest
       ]
       ++ mkdocs-material.optional-dependencies.imaging
-      ++ markdown-exec.optional-dependencies.ansi
+      ++ lib.optionals (markdown-exec != null) markdown-exec.optional-dependencies.ansi
       ++ numcodecs.optional-dependencies.msgpack;
     };
   };
