From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whisperx: add rocmSupport
Date: Wed, 23 Sep 2026 08:18:43 +0000
Message-ID: <566110.patch.36484b9dc017@nixpkgs.nixlore.dev>
In-Reply-To: <566110@nixpkgs.nixlore.dev>
References: <566110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566110/commits/36484b9dc017b77e303bc470d295a1409a25c4e2
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whisperx/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
index a69600afbce7..7aa948cb04f3 100644
--- a/pkgs/development/python-modules/whisperx/default.nix
+++ b/pkgs/development/python-modules/whisperx/default.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   stdenv,
   buildPythonPackage,
@@ -31,7 +32,8 @@
   versionCheckHook,
 
   # enable GPU support
-  cudaSupport ? torch.cudaSupport,
+  cudaSupport ? config.cudaSupport,
+  rocmSupport ? config.rocmSupport,
 }:
 
 let
@@ -39,6 +41,7 @@ let
     ctranslate2-cpp = ctranslate2-cpp.override {
       withCUDA = cudaSupport;
       withCuDNN = cudaSupport;
+      inherit rocmSupport;
     };
   };
 in
