From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glirc: relax bounds, esp. on vty
Date: Sat, 13 Sep 2025 22:29:05 +0000
Message-ID: <442752.patch.d5807463f226@nixpkgs.nixlore.dev>
In-Reply-To: <442752@nixpkgs.nixlore.dev>
References: <442752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442752/commits/d5807463f226976db9b4e298a079aab5b37901a7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e94a0b664b18..a4209982f0fd 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2436,6 +2436,27 @@ with haskellLib;
     }
   );
 
+  # Pick bound changes from development branch, same commit also adds support for Cabal >= 3.14
+  glirc = lib.pipe super.glirc [
+    (warnAfterVersion "2.41")
+    # Revisions only partially (?) include the changes we want
+    (overrideCabal {
+      revision = null;
+      editedCabalFile = null;
+    })
+    (appendPatch (
+      pkgs.fetchpatch {
+        name = "glirc-bounds-plus-cabal-3.14.patch";
+        url = "https://github.com/glguy/irc-core/commit/00ab04700e45f6f7f2ffe4ac992ca73505407516.patch";
+        hash = "sha256-XX6y3lR/a6ofcpkuqczC2A5IyHsAsRfAB+x4hdKu9+o=";
+        includes = [
+          "glirc.cabal"
+          "Setup.hs"
+        ];
+      }
+    ))
+  ];
+
   # 2025-02-11: Too strict bounds on base < 4.17
   ema = doJailbreak super.ema;
 
