From: "shivaraj-bh" <me@shivaraj-bh.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hackage2nixWithOptions, callHackageWithOptions: init
Date: Tue, 20 Jan 2026 10:36:45 +0000
Message-ID: <481913.patch.8c028d130943@nixpkgs.nixlore.dev>
In-Reply-To: <481913@nixpkgs.nixlore.dev>
References: <481913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481913/commits/8c028d1309430d774862a987160aa7a1f760e325
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/make-package-set.nix       | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 40c800bfb422..069be0095cd4 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -210,12 +210,15 @@ let
       fi
     '';
 
-  hackage2nix =
-    name: version:
+  hackage2nix = name: version: self.hackage2nixWithOptions name version "";
+
+  hackage2nixWithOptions =
+    name: version: extraCabal2nixOptions:
     let
       component = all-cabal-hashes-component name version;
     in
     self.haskellSrc2nix {
+      inherit extraCabal2nixOptions;
       name = "${name}-${version}";
       sha256 = ''$(sed -e 's/.*"SHA256":"//' -e 's/".*$//' "${component}/${name}.json")'';
       src = "${component}/${name}.cabal";
@@ -247,6 +250,7 @@ package-set { inherit pkgs lib callPackage; } self
     callPackage
     haskellSrc2nix
     hackage2nix
+    hackage2nixWithOptions
     buildHaskellPackages
     ;
 
@@ -256,7 +260,15 @@ package-set { inherit pkgs lib callPackage; } self
   #
   # e.g., while overriding a package set:
   #    '... foo = self.callHackage "foo" "1.5.3" {}; ...'
-  callHackage = name: version: callPackageKeepDeriver (self.hackage2nix name version);
+  callHackage = name: version: self.callHackageWithOptions name version "";
+
+  # callHackageWithOptions :: Text -> Text -> Text -> AttrSet -> HaskellPackage
+  #
+  # e.g., while overriding a package set:
+  #    '... foo = self.callHackageWithOptions "foo" "1.5.3" "-f some_cabal_flag" {}; ...'
+  callHackageWithOptions =
+    name: version: extraCabal2nixOptions:
+    callPackageKeepDeriver (self.hackage2nixWithOptions name version extraCabal2nixOptions);
 
   # callHackageDirect
   #   :: { pkg :: Text, ver :: Text, sha256 :: Text }
