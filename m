From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.libtorch-ffi: skip the libtorch download explicitly
Date: Mon, 07 Dec 2026 20:58:30 +0000
Message-ID: <598927.patch.d64e81dbdd17@nixpkgs.nixlore.dev>
In-Reply-To: <598927@nixpkgs.nixlore.dev>
References: <598927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598927/commits/d64e81dbdd170665a5dcf9447ffc4cefa4c08ff4
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-nix.nix         | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 98d9a6d7f1e8..9b1f600ccd05 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -2389,11 +2389,16 @@ builtins.intersectAttrs super {
         ])
       )
       (
-        super.libtorch-ffi.override {
-          c10 = pkgs.libtorch-bin;
-          torch = pkgs.libtorch-bin;
-          torch_cpu = pkgs.libtorch-bin;
-        }
+        (overrideCabal (drv: {
+          preConfigure = (drv.preConfigure or "") + ''
+            export LIBTORCH_SKIP_DOWNLOAD=1
+          '';
+        }) super.libtorch-ffi).override
+          {
+            c10 = pkgs.libtorch-bin;
+            torch = pkgs.libtorch-bin;
+            torch_cpu = pkgs.libtorch-bin;
+          }
       );
 
   # Upper bounds of text and bytestring too strict: https://github.com/zsedem/haskell-cpython/pull/24
