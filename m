From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] buildah: use `makeBinaryWrapper`
Date: Wed, 03 Sep 2025 09:03:33 +0000
Message-ID: <439789.patch.ae8511b3fd97@nixpkgs.nixlore.dev>
In-Reply-To: <439789@nixpkgs.nixlore.dev>
References: <439789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439789/commits/ae8511b3fd97cbb394e4c4ca86c5c7bcc5103cd2
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/buildah/wrapper.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/buildah/wrapper.nix b/pkgs/development/tools/buildah/wrapper.nix
index 01aa02dffa84..d0d43b94d82f 100644
--- a/pkgs/development/tools/buildah/wrapper.nix
+++ b/pkgs/development/tools/buildah/wrapper.nix
@@ -1,7 +1,7 @@
 {
   buildah-unwrapped,
   runCommand,
-  makeWrapper,
+  makeBinaryWrapper,
   symlinkJoin,
   lib,
   stdenv,
@@ -63,14 +63,14 @@ runCommand buildah-unwrapped.name
     ];
 
     nativeBuildInputs = [
-      makeWrapper
+      makeBinaryWrapper
     ];
 
   }
   ''
     ln -s ${buildah-unwrapped.man} $man
 
-    mkdir -p $out/bin
+    mkdir -p $out
     ln -s ${buildah-unwrapped}/share $out/share
     makeWrapper ${buildah-unwrapped}/bin/buildah $out/bin/buildah \
       --set CONTAINERS_HELPER_BINARY_DIR ${helpersBin}/bin \
