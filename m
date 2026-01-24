From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] incus-lts: 6.0.5 -> 6.0.5-unstable-2026-01-23
Date: Sat, 24 Jan 2026 02:23:24 +0000
Message-ID: <483243.patch.bfd9dd8b5243@nixpkgs.nixlore.dev>
In-Reply-To: <483243@nixpkgs.nixlore.dev>
References: <483243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483243/commits/bfd9dd8b5243cf98fd3372bb3b93623cfeafbcad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advisories/GHSA-x6jc-phwx-hp32
https://github.com/advisories/GHSA-7f67-crqm-jgh7
(cherry picked from commit c30e7ba4d5053524193e2b4636b15e57287ef72f)
---
 pkgs/by-name/in/incus/generic.nix | 17 ++++++++++-------
 pkgs/by-name/in/incus/lts.nix     | 13 +++++++++++--
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/in/incus/generic.nix b/pkgs/by-name/in/incus/generic.nix
index b47d29f3d04e..c35d687e2b12 100644
--- a/pkgs/by-name/in/incus/generic.nix
+++ b/pkgs/by-name/in/incus/generic.nix
@@ -1,8 +1,9 @@
 {
   hash,
   lts ? false,
-  patches ? [ ],
   nixUpdateExtraArgs ? [ ],
+  patches ? [ ],
+  rev ? null,
   vendorHash,
   version,
 }:
@@ -65,12 +66,14 @@ buildGoModule (finalAttrs: {
     "doc"
   ];
 
-  src = fetchFromGitHub {
-    owner = "lxc";
-    repo = "incus";
-    tag = "v${version}";
-    inherit hash;
-  };
+  src = fetchFromGitHub (
+    {
+      owner = "lxc";
+      repo = "incus";
+      inherit hash;
+    }
+    // (if (rev == null) then { tag = "v${version}"; } else { inherit rev; })
+  );
 
   patches = [ ./docs.patch ] ++ patches;
 
diff --git a/pkgs/by-name/in/incus/lts.nix b/pkgs/by-name/in/incus/lts.nix
index b051c64460c8..cc21599605ef 100644
--- a/pkgs/by-name/in/incus/lts.nix
+++ b/pkgs/by-name/in/incus/lts.nix
@@ -1,11 +1,20 @@
 import ./generic.nix {
-  hash = "sha256-B29HLuw48j7/Er7p/sHen7ohbbACsAjzPr9Nn8eZNR0=";
-  version = "6.0.5";
+  hash = "sha256-Sg3+399EgwEcZ8fp9cb2KEWQtBpYr5PkwTdnGl/AdfA";
+  version = "6.0.5-unstable-2026-01-23";
+  rev = "f8da60633e493bb5c0521981fa031bc909988c95";
   vendorHash = "sha256-KOJqPvp+w7G505ZMJ1weRD2SATmfq1aeyCqmbJ6WMAY=";
   patches = [
     # qemu 9.1 compat, remove when added to LTS
     ./572afb06f66f83ca95efa1b9386fceeaa1c9e11b.patch
     ./0c37b7e3ec65b4d0e166e2127d9f1835320165b8.patch
+    # post 6.0.5 patches, remove >= 6.0.6
+    # ./c5359c809836c0f3b1e6022bf0528bb90ce06ad7.patch
+    # ./57096066959c843e1c413c4a97f64077b95cb397.patch
+    # ./f3dc9c0e6b77bb8765b347564702e026c2a8f9c6.patch
+    # ./d6a1ea3912938dae740cf821cd070e66e7a623ff.patch
+    # ./d6f0a77dd26df4c1ced80ffa63848279fd4330cc.patch
+    # ./92ac6ac999a4928cfdb92c485a048e4d51f471d0.patch
+    # ./f8da60633e493bb5c0521981fa031bc909988c95,patch
   ];
   lts = true;
   nixUpdateExtraArgs = [
