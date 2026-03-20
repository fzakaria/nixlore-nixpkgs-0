From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: allow direct -package-db of haskell derivations
Date: Fri, 20 Mar 2026 21:43:14 +0000
Message-ID: <501772.patch.967bea77612b@nixpkgs.nixlore.dev>
In-Reply-To: <501772@nixpkgs.nixlore.dev>
References: <501772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501772/commits/967bea77612b4fa706e50c93f83ae2fa4b62a65e
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We generate $out/lib/ghc9.10.3/package.conf.d/package.cache.

The purpose of this is to allow non-Nix build systems (buck2, e.g.) to
consume Haskell derivations from nixpkgs without having to create a new
package db for each combination of packages to be used; instead they can
pass `-package-db` once for each desired package to compiler invocations.

Note: I do wonder if this is a mildly silly design on the part of the
buck2-haskell rules given there's surely a reason these caches exist in
the first place i.e. to avoid having to touch a whole bunch of
directories merely to know about packages, and read a single file
instead? Though if this were revised to use anonymous targets for the
package caches, those targets will likely experience very limited
sharing (and the reason they're *not* copying nixpkgs' ghc-with-packages
idea is because it would create false sharing of *all* nix-provided
libs).

The nix equivalent of the thing being avoided is the `ghc-with-packages`
derivations.

Testing plan:
- Built a bad version of this with an overlay, validated that the
  closure size was not appreciably different for hs-opentelemetry-api
  (has lots of dependencies).
- Built up to hscolour on aarch64-darwin, including bootstrapping GHC.
---
 pkgs/development/haskell-modules/generic-builder.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 955c0a438184..eb8581b44d0c 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -905,6 +905,14 @@ lib.fix (
 
               # delete confdir if there are no libraries
               find $packageConfDir -maxdepth 0 -empty -delete;
+
+              # if there *is* anything in there, generate a package cache,
+              # allowing directly using packages with ghc -package-db without
+              # needing to create a ghc-with-packages derivation
+              if [[ -d "$packageConfDir" ]]; then
+                ghc-pkg recache --package-db=$packageConfDir
+              fi
+            '' + lib.optionalString (pname == "hscolour" && (lib.versionAtLeast ghc.version "9.10")) ''
             ''
         }
 
