From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/73] ghc/common-hadrian: skip .1 on versionOlder checks
Date: Fri, 17 Apr 2026 12:28:25 +0000
Message-ID: <510883.patch.6a42f32f4b67@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/6a42f32f4b67671132778f675ccb803d51889a74
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it a tad clearer that this matches only the prior major
versions.
---
 pkgs/development/compilers/ghc/common-hadrian.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 482c2a630c4e..58c9e868d939 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -238,17 +238,17 @@
           hash = "sha256-L3FQvcm9QB59BOiR2g5/HACAufIG08HiT53EIOjj64g=";
         })
       ]
-      ++ lib.optionals (lib.versionOlder version "9.12.1") [
+      ++ lib.optionals (lib.versionOlder version "9.12") [
         (fetchpatch {
           name = "ghc-ppc-support-elf-v2-on-powerpc64-big-endian.patch";
           url = "https://gitlab.haskell.org/ghc/ghc/-/commit/ead75532c9dc915bfa9ebaef0ef5d148e793cc0a.patch";
           # ghc-platform was split out of ghc-boot in ddcdd88c2c95445a87ee028f215d1e876939a4d9
-          postFetch = lib.optionalString (lib.versionOlder version "9.10.1") ''
+          postFetch = lib.optionalString (lib.versionOlder version "9.10") ''
             substituteInPlace $out \
               --replace-fail 'libraries/ghc-platform/src/GHC' 'libraries/ghc-boot/GHC'
           '';
           hash =
-            if lib.versionOlder version "9.10.1" then
+            if lib.versionOlder version "9.10" then
               "sha256-5SVSW1aYoItqHli5QjnudH4zGporYNLDeEo4gZksBZw="
             else
               "sha256-vtjT+TL/7sYPu4rcVV3xCqJQ+uqkyBbf9l0KIi97j/0=";
