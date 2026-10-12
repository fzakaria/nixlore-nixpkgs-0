From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.haskell-debugger: use latest hackage release
Date: Mon, 12 Oct 2026 00:34:52 +0000
Message-ID: <573027.patch.e28e9abd860f@nixpkgs.nixlore.dev>
In-Reply-To: <573027@nixpkgs.nixlore.dev>
References: <573027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573027/commits/e28e9abd860ff28a13c3161d81c717cbb04fadb0
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix        | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 8aa68f3357e6..855e3574c2e1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -224,6 +224,19 @@ with haskellLib;
     ];
   }) super.lsp-test;
 
+  haskell-debugger = lib.pipe super.haskell-debugger [
+    (warnAfterVersion "0.13.1.0")
+    (overrideSrc {
+      version = "0.14.0.0";
+      src = pkgs.fetchFromGitHub {
+        owner = "well-typed";
+        repo = "haskell-debugger";
+        rev = "v0.14.0.0";
+        hash = "sha256-2rnFKNogbFJzos3oKfMCI2IFEP3adCb5XFj2nw/BECc";
+      };
+    })
+  ];
+
   #######################################
   ### HASKELL-LANGUAGE-SERVER SECTION ###
   #######################################
