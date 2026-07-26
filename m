From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shell: cleanup 26.05 x86_64-darwin special case
Date: Sun, 26 Jul 2026 20:12:18 +0000
Message-ID: <546051.patch.df5791d7134e@nixpkgs.nixlore.dev>
In-Reply-To: <546051@nixpkgs.nixlore.dev>
References: <546051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546051/commits/df5791d7134efe4d7fbc816746310b6445b8cc5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the 26.05 x86_64-darwin special case directly into the `nixpkgs`
parameter default, avoiding the need for a `nixpkgs'` binding.

This allows reverting the formatting change to the `inherit (import ./ci { … })`
line, making post-26.05 cleanup easier.

Follow-up-to: f86bce24974ec79a2d5e2c3668bde6475baf36cd
(cherry picked from commit a20ff8c3fb6579d194eda3a87ff9d0188772c53d)
---
 shell.nix | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/shell.nix b/shell.nix
index 81ef55a637f3..e16b9caa950f 100644
--- a/shell.nix
+++ b/shell.nix
@@ -13,15 +13,10 @@
 #
 {
   system ? builtins.currentSystem,
-  nixpkgs ? null,
-}:
-let
-  version = builtins.readFile ./.version;
-
-  # On 26.05 we need a CI-pinned Nixpkgs revision that supports x86_64-darwin.
-  # TODO: remove after 26.05 support ends.
-  nixpkgs' =
-    if nixpkgs == null && system == "x86_64-darwin" && version == "26.05" then
+  nixpkgs ? (
+    # On 26.05 we need a CI-pinned Nixpkgs revision that supports x86_64-darwin.
+    # TODO: remove after 26.05 support ends.
+    if system == "x86_64-darwin" && (builtins.readFile ./.version) == "26.05" then
       let
         pinned = (builtins.fromJSON (builtins.readFile ./ci/pinned.json)).pins;
         warn = builtins.warn or (import ./lib).warn;
@@ -44,16 +39,11 @@ let
         sha256 = hash;
       }
     else
-      nixpkgs;
-
-  inherit
-    (import ./ci {
-      inherit system;
-      nixpkgs = nixpkgs';
-    })
-    pkgs
-    fmt
-    ;
+      null
+  ),
+}:
+let
+  inherit (import ./ci { inherit nixpkgs system; }) pkgs fmt;
 
   # For `nix-shell -A hello`
   curPkgs = removeAttrs (import ./. { inherit system; }) [
