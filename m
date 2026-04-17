From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/73] top-level/release-haskell.nix: don't test microhs on musl, add hugs
Date: Fri, 17 Apr 2026 12:28:31 +0000
Message-ID: <510883.patch.2be5dcd9dbbd@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/2be5dcd9dbbd47e9e18c023160798ced6932a9f6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index a516108461d9..6ed29a18e494 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -293,6 +293,7 @@ let
         hlint
         hpack
         hscolour
+        hugs
         icepeak
         ihaskell
         jacinda
@@ -376,7 +377,10 @@ let
             "aarch64-darwin"
           ]
           {
-            haskell.compiler = packagePlatforms pkgs.pkgsMusl.haskell.compiler;
+            haskell.compiler = packagePlatforms (
+              # hugs doesn't build on musl yet
+              lib.filterAttrs (name: _: !(lib.hasPrefix "microhs" name)) pkgs.pkgsMusl.haskell.compiler
+            );
 
             # Get some cache going for MUSL-enabled GHC.
             haskellPackages = {
