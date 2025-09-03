From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpaw: fix darwin build
Date: Wed, 03 Sep 2025 08:39:22 +0000
Message-ID: <439784.patch.50af498ece0a@nixpkgs.nixlore.dev>
In-Reply-To: <439784@nixpkgs.nixlore.dev>
References: <439784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439784/commits/50af498ece0a94a98562be0693becd6790b28edf
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gpaw/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gpaw/default.nix b/pkgs/development/python-modules/gpaw/default.nix
index d421dee6f0e9..61a54536569c 100644
--- a/pkgs/development/python-modules/gpaw/default.nix
+++ b/pkgs/development/python-modules/gpaw/default.nix
@@ -36,7 +36,7 @@ let
 
       # BLAS
       libraries += ['blas']
-      library_dirs += ['${blas}/lib']
+      library_dirs += ['${lib.getLib blas}/lib']
 
       # FFTW
       fftw = True
@@ -51,9 +51,8 @@ let
       libxc = True
       if libxc:
         xc = '${libxc}/'
-        include_dirs += [xc + 'include']
-        library_dirs += [xc + 'lib/']
-        extra_link_args += ['-Wl,-rpath={xc}/lib'.format(xc=xc)]
+        include_dirs += ['${lib.getDev libxc}/include']
+        library_dirs += ['${lib.getLib libxc}/lib']
         if 'xc' not in libraries:
           libraries.append('xc')
 
@@ -61,9 +60,8 @@ let
       libvdwxc = True
       if libvdwxc:
         vdwxc = '${libvdwxc}/'
-        extra_link_args += ['-Wl,-rpath=%s/lib' % vdwxc]
-        library_dirs += ['%s/lib' % vdwxc]
-        include_dirs += ['%s/include' % vdwxc]
+        library_dirs += ['${lib.getLib libvdwxc}/lib']
+        include_dirs += ['${lib.getDev libvdwxc}/include']
         libraries += ['vdwxc']
     '';
   };
