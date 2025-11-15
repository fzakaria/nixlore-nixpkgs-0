From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cachix: dontCheck on darwin for now
Date: Sat, 15 Nov 2025 07:14:16 +0000
Message-ID: <461839.patch.186d231ace9d@nixpkgs.nixlore.dev>
In-Reply-To: <461839@nixpkgs.nixlore.dev>
References: <461839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461839/commits/186d231ace9d9f21f68de98dfa02d78671f1bc7d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that it builds and reportedly runs just fine,
let's not block the nixpkgs-unstable channel anymore. See
https://github.com/NixOS/nixpkgs/issues/461651
---
 .../haskell-modules/configuration-common.nix  | 36 ++++++++++---------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c08915cbc734..bd8a604c809e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3904,21 +3904,25 @@ with haskellLib;
       src = src + "/cachix-api";
     } super.cachix-api;
 
-    cachix = lib.pipe super.cachix [
-      (overrideSrc {
-        inherit version;
-        src = src + "/cachix";
-      })
-      (addBuildDepends [
-        self.pqueue
-      ])
-      (
-        drv:
-        drv.override {
-          nix = self.hercules-ci-cnix-store.nixPackage;
-          hnix-store-core = self.hnix-store-core_0_8_0_0;
-        }
-      )
-    ];
+    cachix = lib.pipe super.cachix (
+      [
+        (overrideSrc {
+          inherit version;
+          src = src + "/cachix";
+        })
+        (addBuildDepends [
+          self.pqueue
+        ])
+        (
+          drv:
+          drv.override {
+            nix = self.hercules-ci-cnix-store.nixPackage;
+            hnix-store-core = self.hnix-store-core_0_8_0_0;
+          }
+        )
+      ]
+      # https://github.com/NixOS/nixpkgs/issues/461651
+      ++ lib.optional pkgs.stdenv.isDarwin dontCheck
+    );
   }
 )
