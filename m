From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] haskellPackages.yesod-static: patch to use ram over memory
Date: Sun, 17 May 2026 14:03:06 +0000
Message-ID: <521260.patch.3f450dd19be6@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260/commits/3f450dd19be66465faa202c6bed64ae04196a15e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, the package will not work together with crypton >= 1.1.
Since we know our version of crypton and, that memory will not be used,
we end up with a very simple patch.
---
 .../haskell-modules/configuration-common.nix  |  6 +++++
 .../yesod-static-crypton-1.1-and-ram.patch    | 26 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/yesod-static-crypton-1.1-and-ram.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3db95aa5530c..db59d2ec1291 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -430,6 +430,12 @@ with haskellLib;
   # https://github.com/yesodweb/shakespeare/issues/294
   shakespeare = dontCheck super.shakespeare;
 
+  # Switch yesod-static from memory to ram to match crypton >= 1.1,
+  # waiting on https://github.com/yesodweb/yesod/pull/1916
+  yesod-static = appendPatches [
+    ./patches/yesod-static-crypton-1.1-and-ram.patch
+  ] (super.yesod-static.override { memory = self.ram; });
+
   # https://github.com/haskell-numerics/random-fu/issues/100
   rvar = appendPatch (fetchpatch {
     url = "https://github.com/adamConnerSax/random-fu/commit/51ba79d2cea5279821523a3861d4ec7196e71759.patch";
diff --git a/pkgs/development/haskell-modules/patches/yesod-static-crypton-1.1-and-ram.patch b/pkgs/development/haskell-modules/patches/yesod-static-crypton-1.1-and-ram.patch
new file mode 100644
index 000000000000..8f7a7907ef31
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/yesod-static-crypton-1.1-and-ram.patch
@@ -0,0 +1,26 @@
+Compare https://github.com/yesodweb/yesod/pull/1916
+
+---
+
+diff --git a/yesod-static/yesod-static.cabal b/yesod-static/yesod-static.cabal
+index f91c905c..50881677 100644
+--- a/yesod-static.cabal
++++ b/yesod-static.cabal
+@@ -45,7 +45,7 @@ library
+                    , hashable              >= 1.1
+                    , hjsmin
+                    , http-types            >= 0.7
+-                   , memory
++                   , ram                   >= 0.21 && < 0.23
+                    , mime-types            >= 0.1
+                    , process
+                    , template-haskell
+@@ -106,7 +106,7 @@ test-suite tests
+                    , filepath
+                    , hjsmin
+                    , http-types
+-                   , memory
++                   , ram
+                    , mime-types
+                    , process
+                    , template-haskell
