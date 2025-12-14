From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcxr: flip back from `mold` to `mold-unwrapped`
Date: Sun, 14 Dec 2025 09:05:05 +0000
Message-ID: <470663.patch.998cf9d1dab5@nixpkgs.nixlore.dev>
In-Reply-To: <470663@nixpkgs.nixlore.dev>
References: <470663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470663/commits/998cf9d1dab54b75a24436b74b0bfe18728f152d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With recent default change of `mold` to wrappper
`evcxr` started failing as:

```
$ echo 42 | nix run -f. evcxr
Welcome to evcxr. For help, type :help
Error: Compilation failed, but no parsable errors were found. STDERR:
mold: fatal: unknown command line option: -run

STDOUT:

```

The change fixes `evcxr` for me:

```
$ echo 42 | nix run -f. evcxr
Welcome to evcxr. For help, type :help
42
```
---
 pkgs/by-name/ev/evcxr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
index 6b6c235dfadc..fb6528a60c9e 100644
--- a/pkgs/by-name/ev/evcxr/package.nix
+++ b/pkgs/by-name/ev/evcxr/package.nix
@@ -9,7 +9,7 @@
   libiconv,
   cargo,
   gcc,
-  mold,
+  mold-unwrapped,
   rustc,
   nix-update-script,
 
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
                 gcc
                 rustc
               ]
-              ++ lib.optional withMold mold
+              ++ lib.optional withMold mold-unwrapped
             )
           } \
           --set-default RUST_SRC_PATH "$RUST_SRC_PATH"
