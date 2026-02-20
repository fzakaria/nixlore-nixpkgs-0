From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sile.tests: fix the eval
Date: Fri, 20 Feb 2026 22:31:56 +0000
Message-ID: <492601.patch.e9b71a479c92@nixpkgs.nixlore.dev>
In-Reply-To: <492601@nixpkgs.nixlore.dev>
References: <492601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492601/commits/e9b71a479c928386809c39aa83a5adb0277d958b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the eval fails on `master` as:

    $ nix build --no-link -f. sile.tests
    error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'sile-test'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'FONTCONFIG_FILE' of derivation 'sile-test'
         at pkgs/by-name/si/sile/package.nix:164:32:
          163|           ];
          164|           inherit (finalAttrs) FONTCONFIG_FILE;
             |                                ^
          165|         }

       error: attribute 'FONTCONFIG_FILE' missing
       at pkgs/by-name/si/sile/package.nix:164:32:
          163|           ];
          164|           inherit (finalAttrs) FONTCONFIG_FILE;
             |                                ^
          165|         }

Co-authored-by: Jo <jopejoe1@missing.ninja>
---
 pkgs/by-name/si/sile/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sile/package.nix b/pkgs/by-name/si/sile/package.nix
index 3d8b5c8f60e5..7981bc0ee861 100644
--- a/pkgs/by-name/si/sile/package.nix
+++ b/pkgs/by-name/si/sile/package.nix
@@ -161,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
             poppler-utils
             finalAttrs.finalPackage
           ];
-          inherit (finalAttrs) FONTCONFIG_FILE;
+          env.FONTCONFIG_FILE = finalAttrs.env.FONTCONFIG_FILE;
         }
         ''
           output=$(mktemp -t selfcheck-XXXXXX.pdf)
