From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] linuxPackages.openafs: Use buildFlags
Date: Sun, 06 Dec 2026 22:05:19 +0000
Message-ID: <598486.patch.13cc6134e446@nixpkgs.nixlore.dev>
In-Reply-To: <598486@nixpkgs.nixlore.dev>
References: <598486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598486/commits/13cc6134e446b38a5ad9e9fa0dbdbe880e298f70
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit bf2056b848e5e3026a36794a4ddeb0579574584b)
---
 pkgs/by-name/op/openafs/module.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index 283ac99113f2..510c53dfb938 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -48,15 +48,16 @@ stdenv.mkDerivation {
     "--with-gssapi"
   ];
 
+  buildFlags = [
+    "V=1"
+    "only_libafs"
+  ];
+
   preConfigure = ''
     patchShebangs .
     ./regen.sh -q
   '';
 
-  buildPhase = ''
-    make V=1 only_libafs
-  '';
-
   installPhase = ''
     mkdir -p ${modDestDir}
     cp src/libafs/MODLOAD-*/libafs-${kernel.modDirVersion}.* ${modDestDir}/libafs.ko
