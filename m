From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libressl_{3_9,4_0,4_1,4_2}: use a patch for cmake pkgconfig paths
Date: Wed, 15 Oct 2025 10:31:43 +0000
Message-ID: <452212.patch.74a66882e939@nixpkgs.nixlore.dev>
In-Reply-To: <452212@nixpkgs.nixlore.dev>
References: <452212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452212/commits/74a66882e93973c59cb52c06ec6484155d0ceb67
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cmake-install-full-dirs.3.9.patch         | 17 +++++++++++++++
 pkgs/by-name/li/libressl/default.nix          | 21 +++++++++++++------
 2 files changed, 32 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/li/libressl/cmake-install-full-dirs.3.9.patch

diff --git a/pkgs/by-name/li/libressl/cmake-install-full-dirs.3.9.patch b/pkgs/by-name/li/libressl/cmake-install-full-dirs.3.9.patch
new file mode 100644
index 000000000000..69a4b102be64
--- /dev/null
+++ b/pkgs/by-name/li/libressl/cmake-install-full-dirs.3.9.patch
@@ -0,0 +1,17 @@
+diff --git c/CMakeLists.txt w/CMakeLists.txt
+index 01a42fb..1a9a505 100644
+--- c/CMakeLists.txt
++++ w/CMakeLists.txt
+@@ -515,9 +515,9 @@ if(ENABLE_LIBRESSL_INSTALL)
+ 	if(NOT MSVC)
+ 		# Create pkgconfig files.
+ 		set(prefix      ${CMAKE_INSTALL_PREFIX})
+-		set(exec_prefix \${prefix})
+-		set(libdir      \${exec_prefix}/${CMAKE_INSTALL_LIBDIR})
+-		set(includedir  \${prefix}/include)
++		set(exec_prefix ${CMAKE_INSTALL_FULL_BINDIR})
++		set(libdir      ${CMAKE_INSTALL_FULL_LIBDIR})
++		set(includedir  ${CMAKE_INSTALL_FULL_INCLUDEDIR})
+ 		if(PLATFORM_LIBS)
+ 			string(REGEX REPLACE ";" " -l" PLATFORM_LDADD ";${PLATFORM_LIBS}")
+ 		endif()
diff --git a/pkgs/by-name/li/libressl/default.nix b/pkgs/by-name/li/libressl/default.nix
index 7528e89a33d6..f4cbfbc673df 100644
--- a/pkgs/by-name/li/libressl/default.nix
+++ b/pkgs/by-name/li/libressl/default.nix
@@ -37,9 +37,6 @@ let
         # .note.GNU-stack section, and if that section is missing from any object,
         # the linker will make the stack executable.
         "-DCMAKE_C_FLAGS=-DHAVE_GNU_STACK"
-        # libressl will append this to the regular prefix for libdir
-        "-DCMAKE_INSTALL_LIBDIR=lib"
-
         "-DTLS_DEFAULT_CA_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt"
       ]
       ++ lib.optional buildShared "-DBUILD_SHARED_LIBS=ON";
@@ -50,9 +47,6 @@ let
       # removing ./configure pre-config.
       preConfigure = ''
         rm configure
-        substituteInPlace CMakeLists.txt \
-          --replace-fail 'exec_prefix \''${prefix}' "exec_prefix ${placeholder "bin"}" \
-          --replace-fail 'libdir      \''${exec_prefix}' 'libdir \''${prefix}'
       '';
 
       inherit patches;
@@ -116,6 +110,11 @@ let
         ];
       };
     };
+  # https://github.com/libressl/portable/pull/1206
+  common-cmake-install-full-dirs-patch = fetchpatch {
+    url = "https://github.com/libressl/portable/commit/a15ea0710398eaeed3be53cf643e80a1e80c981d.patch";
+    hash = "sha256-Mlf4SrGCCqALQicbGtmVGdkdfcE8DEGYkOuVyG2CozM=";
+  };
 in
 {
   libressl_3_9 = generic {
@@ -129,6 +128,9 @@ in
         url = "https://github.com/libressl/portable/commit/e6c7de3f03c51fbdcf5ad88bf12fe9e128521f0d.patch";
         hash = "sha256-LJy3fjbnc9h5DG3/+8bLECwJeBpPxy3hU8sPuhovmcw=";
       })
+      # common-cmake-install-full-dirs-patch doesn't apply for this version, so
+      # this is a manual backport
+      ./cmake-install-full-dirs.3.9.patch
     ];
   };
 
@@ -149,6 +151,7 @@ in
         '';
         hash = "sha256-dEdtmHHiR7twAqgebXv1Owle/KYCak71NhDCp0PdseU=";
       })
+      common-cmake-install-full-dirs-patch
     ];
   };
 
@@ -166,10 +169,16 @@ in
         }
       } include/arch/loongarch64/opensslconf.h
     '';
+    patches = [
+      common-cmake-install-full-dirs-patch
+    ];
   };
 
   libressl_4_2 = generic {
     version = "4.2.0";
     hash = "sha256-D326RNfLjfjVPyz78ZVSVLwSjgCJWV8aui+s+u6ECLI=";
+    patches = [
+      common-cmake-install-full-dirs-patch
+    ];
   };
 }
