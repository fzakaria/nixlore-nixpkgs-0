From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.foundation: fix on ghcjs
Date: Wed, 18 Feb 2026 03:04:45 +0000
Message-ID: <491593.patch.5bda4227ab5c@nixpkgs.nixlore.dev>
In-Reply-To: <491593@nixpkgs.nixlore.dev>
References: <491593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491593/commits/5bda4227ab5cafaf6e56665c8b007f03c19aad76
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix       |  4 ++++
 .../haskell-modules/patches/foundation-ghcjs.patch | 14 ++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/foundation-ghcjs.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3cb4d376fb13..eadc97a06776 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -509,6 +509,10 @@ with haskellLib;
 
   ] super.basement;
 
+  # Repo is archived, package is abandoned: https://github.com/haskell-foundation/foundation
+  # Fixes compilation on ghcjs
+  foundation = appendPatch ./patches/foundation-ghcjs.patch super.foundation;
+
   # Fixes compilation of memory with GHC >= 9.4 on 32bit platforms
   # https://github.com/vincenthz/hs-memory/pull/99
   memory = appendPatches [
diff --git a/pkgs/development/haskell-modules/patches/foundation-ghcjs.patch b/pkgs/development/haskell-modules/patches/foundation-ghcjs.patch
new file mode 100644
index 000000000000..1b2cd33d63ab
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/foundation-ghcjs.patch
@@ -0,0 +1,14 @@
+diff --git a/foundation.cabal b/foundation.cabal
+index d33d874..654488b 100644
+--- a/foundation.cabal
++++ b/foundation.cabal
+@@ -169,7 +169,8 @@ library
+                      Foundation.System.Bindings.Hs
+ 
+   include-dirs:      cbits
+-  c-sources:         cbits/foundation_random.c
++  if !os(ghcjs)
++    c-sources:       cbits/foundation_random.c
+                      cbits/foundation_network.c
+                      cbits/foundation_time.c
+                      cbits/foundation_utf8.c
