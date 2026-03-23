From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffe: fix build
Date: Mon, 23 Mar 2026 11:33:15 +0000
Message-ID: <502545.patch.953727ad6747@nixpkgs.nixlore.dev>
In-Reply-To: <502545@nixpkgs.nixlore.dev>
References: <502545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502545/commits/953727ad6747dd1476c35dc3564f5c9221142384
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boost doesn't split out the system module anymore.
---
 pkgs/applications/science/math/caffe/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
index 24f00b3a4bce..75528a032e81 100644
--- a/pkgs/applications/science/math/caffe/default.nix
+++ b/pkgs/applications/science/math/caffe/default.nix
@@ -130,9 +130,12 @@ stdenv.mkDerivation rec {
   );
 
   postPatch = ''
-    substituteInPlace src/caffe/util/io.cpp --replace \
+    substituteInPlace src/caffe/util/io.cpp --replace-fail \
       'SetTotalBytesLimit(kProtoReadBytesLimit, 536870912)' \
       'SetTotalBytesLimit(kProtoReadBytesLimit)'
+    substituteInPlace cmake/Dependencies.cmake --replace-fail \
+      'find_package(Boost 1.55 REQUIRED COMPONENTS system thread filesystem)' \
+      'find_package(Boost 1.55 REQUIRED COMPONENTS thread filesystem)'
   '';
 
   preConfigure = lib.optionalString pythonSupport ''
