From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] linuxPackages.openafs: Use buildFlags
Date: Thu, 03 Dec 2026 21:05:38 +0000
Message-ID: <597211.patch.bf2056b848e5@nixpkgs.nixlore.dev>
In-Reply-To: <597211@nixpkgs.nixlore.dev>
References: <597211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597211/commits/bf2056b848e5e3026a36794a4ddeb0579574584b
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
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
