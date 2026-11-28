From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katago: modernize
Date: Sat, 28 Nov 2026 21:06:35 +0000
Message-ID: <594716.patch.816b10feb907@nixpkgs.nixlore.dev>
In-Reply-To: <594716@nixpkgs.nixlore.dev>
References: <594716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594716/commits/816b10feb9074f50a03b980de42ffd4ac33e9356
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ka/katago/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/katago/package.nix b/pkgs/by-name/ka/katago/package.nix
index a4e3452116c1..d5a6491f741b 100644
--- a/pkgs/by-name/ka/katago/package.nix
+++ b/pkgs/by-name/ka/katago/package.nix
@@ -47,17 +47,21 @@ stdenv'.mkDerivation rec {
   pname = "katago";
   version = "1.16.5";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "lightvector";
     repo = "katago";
-    rev = "v${version}";
-    sha256 = "sha256-+s4JO6+UMyeSHUqyRFEhJD2kmsdhcydanFWjTqxC1Tc=";
+    tag = "v${version}";
+    hash = "sha256-+s4JO6+UMyeSHUqyRFEhJD2kmsdhcydanFWjTqxC1Tc=";
   };
 
   nativeBuildInputs = [
     cmake
     makeWrapper
-  ];
+  ]
+  ++ lib.optionals (backend == "cuda") [ cudaPackages.cuda_nvcc ];
 
   # Included from release 1.16.2:
   # https://github.com/lightvector/KataGo/commit/9030f72d152da42c1dd03590aa5116993ea842f6
@@ -80,7 +84,6 @@ stdenv'.mkDerivation rec {
     [
       cccl
       cuda_cudart
-      cuda_nvcc
       cudnn
       libcublas
     ]
@@ -136,6 +139,7 @@ stdenv'.mkDerivation rec {
     description = "Go engine modeled after AlphaGo Zero";
     mainProgram = "katago";
     homepage = "https://github.com/lightvector/katago";
+    changelog = "https://github.com/lightvector/KataGo/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.omnipotententity ];
     platforms = [ "x86_64-linux" ];
