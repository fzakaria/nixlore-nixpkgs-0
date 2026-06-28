From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.git.lix: 2.96.0-pre-20260408 -> 2.96.0-pre-20260627
Date: Sun, 28 Jun 2026 10:11:24 +0000
Message-ID: <536249.patch.e4584c41559c@nixpkgs.nixlore.dev>
In-Reply-To: <536249@nixpkgs.nixlore.dev>
References: <536249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536249/commits/e4584c41559ce6e672c4904956483037754ce8a1
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/common-lix.nix | 1 +
 pkgs/tools/package-management/lix/default.nix    | 8 ++++----
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index d5277055efd2..454dc470f7bb 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -220,6 +220,7 @@ stdenv.mkDerivation (finalAttrs: {
         p.tappy
         p.ruff
       ]
+      ++ lib.optionals (lib.versionAtLeast version "2.96") [ p.mistletoe ]
       ++ lib.optionals usesCapnp [ p.pycapnp ]
     ))
     pkg-config
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 392320cb4d02..36632ec162a3 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -233,20 +233,20 @@ lib.makeExtensible (
       attrName = "git";
 
       lix-args = rec {
-        version = "2.96.0-pre-20260408_${builtins.substring 0 12 src.rev}";
+        version = "2.96.0-pre-20260627_${builtins.substring 0 12 src.rev}";
 
         src = fetchFromGitea {
           domain = "git.lix.systems";
           owner = "lix-project";
           repo = "lix";
-          rev = "bc9fb560ac2d36cd317a856ee96785ea2055fbff";
-          hash = "sha256-bONRPjhk5OZdnkQZexZNJzlvwIPg31Gy7fNiwGoX3BQ=";
+          rev = "7868f52c2a0261ce7cb312511ef339d59a9285ad";
+          hash = "sha256-jC8GeHxrLJp3l4sOK/OEmfQ1zyQiYvbErVdZUJN+wco=";
         };
 
         cargoDeps = rustPlatform.fetchCargoVendor {
           name = "lix-${version}";
           inherit src;
-          hash = "sha256-a5XtutX+NS4wOqxeqbscWZMs99teKick5+cQfbCRGxQ=";
+          hash = "sha256-APm8m6SVEAO17BBCka13u85/87Bj+LePP7Y3zHA3Mpg=";
         };
       };
     };
