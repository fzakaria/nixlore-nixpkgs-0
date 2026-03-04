From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkosi: only provide libs from nix if path exists
Date: Wed, 04 Mar 2026 23:12:22 +0000
Message-ID: <496723.patch.3dfece086cef@nixpkgs.nixlore.dev>
In-Reply-To: <496723@nixpkgs.nixlore.dev>
References: <496723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496723/commits/3dfece086cefc9f49ab9b36b559c8eac85340830
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using a tools tree, we may not be able to access this location and
actually want the normal lookup to happen.
---
 pkgs/by-name/mk/mkosi/0002-Fix-library-resolving.patch | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mk/mkosi/0002-Fix-library-resolving.patch b/pkgs/by-name/mk/mkosi/0002-Fix-library-resolving.patch
index 3901d44c8039..31b58b8c011d 100644
--- a/pkgs/by-name/mk/mkosi/0002-Fix-library-resolving.patch
+++ b/pkgs/by-name/mk/mkosi/0002-Fix-library-resolving.patch
@@ -11,7 +11,7 @@ Signed-off-by: Moritz Sanft <58110325+msanft@users.noreply.github.com>
  1 file changed, 2 insertions(+), 2 deletions(-)
 
 diff --git a/mkosi/sandbox.py b/mkosi/sandbox.py
-index 4a41f333a764bc41abbd36302bd9fe86baa45a3f..1ce102597f1935deadcec475ec873eab9ca03c22 100755
+index 4a41f333a764bc41abbd36302bd9fe86baa45a3f..1f7f133912c022a9fb3258437f4ed09872d79dd4 100755
 --- a/mkosi/sandbox.py
 +++ b/mkosi/sandbox.py
 @@ -124,7 +124,7 @@ class cap_user_data_t(ctypes.Structure):
@@ -19,7 +19,7 @@ index 4a41f333a764bc41abbd36302bd9fe86baa45a3f..1ce102597f1935deadcec475ec873eab
  
  
 -libc = ctypes.CDLL(None, use_errno=True)
-+libc = ctypes.CDLL("@LIBC@", use_errno=True)
++libc = ctypes.CDLL("@LIBC@" if os.path.exists("@LIBC@") else None, use_errno=True)
  
  libc.syscall.restype = ctypes.c_long
  libc.unshare.argtypes = (ctypes.c_int,)
@@ -28,7 +28,7 @@ index 4a41f333a764bc41abbd36302bd9fe86baa45a3f..1ce102597f1935deadcec475ec873eab
          return
  
 -    libseccomp = ctypes.CDLL("libseccomp.so.2")
-+    libseccomp = ctypes.CDLL("@LIBSECCOMP@")
++    libseccomp = ctypes.CDLL("@LIBSECCOMP@" if os.path.exists("@LIBSECCOMP@") else "libseccomp.so.2")
      if libseccomp is None:
          raise FileNotFoundError("libseccomp.so.2")
  
