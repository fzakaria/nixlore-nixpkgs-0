From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.proto3-suite: fix build
Date: Mon, 03 Nov 2025 22:49:21 +0000
Message-ID: <458271.patch.02b355acd2a8@nixpkgs.nixlore.dev>
In-Reply-To: <458271@nixpkgs.nixlore.dev>
References: <458271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458271/commits/02b355acd2a813b00ddfb496ab6c872392fbdc81
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix         | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2037e2a07b9c..d31e2e788679 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2979,9 +2979,19 @@ with haskellLib;
 
   # 2024-07-27: building test component requires non-trivial custom build steps
   # https://github.com/awakesecurity/proto3-suite/blob/bec9d40e2767143deed5b2d451197191f1d8c7d5/nix/overlays/haskell-packages.nix#L311
+  # Hackage release trails a good deal behind master
   proto3-suite = lib.pipe super.proto3-suite [
-    dontCheck # Hackage release trails a good deal behind master
+    dontCheck
     doJailbreak
+    (overrideSrc {
+      version = "0.9.0-unstable-2025-04-10";
+      src = pkgs.fetchFromGitHub {
+        owner = "awakesecurity";
+        repo = "proto3-suite";
+        rev = "24bb3f9c6c83b4ecc31783fa5a8fa4406e6ef0d8";
+        hash = "sha256-009UNd1rEg/wDCCxReQWhPwHaONwlB6l6qoIPR0mVBU=";
+      };
+    })
   ];
 
   # Tests require docker
