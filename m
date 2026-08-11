From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbclPackages.cephes: fix patch file
Date: Tue, 11 Aug 2026 08:38:41 +0000
Message-ID: <551412.patch.9b0fb92b5f13@nixpkgs.nixlore.dev>
In-Reply-To: <551412@nixpkgs.nixlore.dev>
References: <551412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551412/commits/9b0fb92b5f13e887f0ea95e34f541905ebe73bc3
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lisp-modules/patches/cephes-make.patch          | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/lisp-modules/patches/cephes-make.patch b/pkgs/development/lisp-modules/patches/cephes-make.patch
index 10446972a115..55c43838a650 100644
--- a/pkgs/development/lisp-modules/patches/cephes-make.patch
+++ b/pkgs/development/lisp-modules/patches/cephes-make.patch
@@ -8,14 +8,13 @@
 +    (let* ((lib-dir #P"@out@/scipy-cephes/")
             (lib (make-pathname :directory (pathname-directory lib-dir)
                                 :name #+(or (and unix (not darwin)) windows win32) "libmd"
- 			       #+(and darwin arm64) "libmd-arm64"
+ 			                   #+(and darwin arm64) "libmd-arm64"
 @@ -30,7 +30,7 @@
- 	  (format *error-output* "Library ~S exists, skipping build" lib)
- 	  (format *error-output* "Building ~S~%" lib))
+ 	      (format *compile-verbose* "Library ~S exists, skipping build" lib)
+ 	      (format *compile-verbose* "Building ~S~%" lib))
        (unless built
--	(chdir (native-namestring lib-dir))
-+	(chdir "scipy-cephes")
- 	(run-program "make" :output t)))))
+-	    (chdir (native-namestring lib-dir))
++	    (chdir "scipy-cephes")
+ 	    (run-program "make" :output *compile-verbose*)))))
  
  (defsystem "cephes"
-
