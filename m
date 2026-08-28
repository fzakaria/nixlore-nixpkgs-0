From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.packagesFromDirectoryRecursive: put recurseIntoAttrs inside scope
Date: Fri, 28 Aug 2026 07:26:08 +0000
Message-ID: <557276.patch.84937dfbe5bc@nixpkgs.nixlore.dev>
In-Reply-To: <557276@nixpkgs.nixlore.dev>
References: <557276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557276/commits/84937dfbe5bc835d589767ca47ce72856c98815c
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows keeping the recurseForDerivations tag if the user decides to
override the scope with `.overrideScope ...`.
---
 lib/filesystem.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/filesystem.nix b/lib/filesystem.nix
index 47ca72543ca6..f2a5f195709a 100644
--- a/lib/filesystem.nix
+++ b/lib/filesystem.nix
@@ -431,9 +431,9 @@ in
       # See:
       #  [lib.makeScope](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope) and
       #  [lib.recurseIntoAttrs](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.makeScope)
-      recurseIntoAttrs (
-        makeScope newScope (
-          self:
+      makeScope newScope (
+        self:
+        recurseIntoAttrs (
           # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
           processDir (
             args
