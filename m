From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskell: Use `dev` output in ghcWithPackages
Date: Fri, 20 Mar 2026 16:19:36 +0000
Message-ID: <501668.patch.b2b8eda84a79@nixpkgs.nixlore.dev>
In-Reply-To: <501668@nixpkgs.nixlore.dev>
References: <501668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501668/commits/b2b8eda84a790d3a55b9e5935aa29a984483b543
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index 9968ea355363..83970d313bdb 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -63,9 +63,10 @@ let
   docDir = "$out/share/doc/ghc/html";
   packageCfgDir = "${libDir}/package.conf.d";
   paths = lib.concatLists (
-    map (pkg: [ pkg ] ++ lib.optionals installDocumentation [ (lib.getOutput "doc" pkg) ]) (
-      lib.filter (x: x ? isHaskellLibrary) (lib.closePropagation packages)
-    )
+    map (
+      pkg:
+      [ (lib.getOutput "dev" pkg) ] ++ lib.optionals installDocumentation [ (lib.getOutput "doc" pkg) ]
+    ) (lib.filter (x: x ? isHaskellLibrary) (lib.closePropagation packages))
   );
   hasLibraries = lib.any (x: x.isHaskellLibrary) paths;
   # Clang is needed on Darwin for -fllvm to work.
