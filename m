From: "nick-linux8" <nick.stationengineer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] frei0r: gate gavl to linux & add the cmake flag to disable
Date: Wed, 05 Aug 2026 06:29:27 +0000
Message-ID: <549406.patch.f7a4fbc5df81@nixpkgs.nixlore.dev>
In-Reply-To: <549406@nixpkgs.nixlore.dev>
References: <549406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549406/commits/f7a4fbc5df81a5dce35c06fa89b734b92c95f128
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frei0r/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/frei0r/package.nix b/pkgs/by-name/fr/frei0r/package.nix
index 3f163cb95631..5b46b5cbcd61 100644
--- a/pkgs/by-name/fr/frei0r/package.nix
+++ b/pkgs/by-name/fr/frei0r/package.nix
@@ -32,14 +32,20 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     cairo
-    gavl
     opencv
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gavl
+  ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_cudart
     cudaPackages.cuda_nvcc
   ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "WITHOUT_GAVL" (!stdenv.hostPlatform.isLinux))
+  ];
+
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     for f in $out/lib/frei0r-1/*.so* ; do
       ln -s $f "''${f%.*}.dylib"
