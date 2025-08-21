From: "Raf Pauwels" <rs_net.git@pauwels-cordier.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libg15render: add standard headers to fix build with GCC 14
Date: Thu, 21 Aug 2025 23:11:04 +0000
Message-ID: <435706.patch.1dea48eed6c9@nixpkgs.nixlore.dev>
In-Reply-To: <435706@nixpkgs.nixlore.dev>
References: <435706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435706/commits/1dea48eed6c9d95f37831c2aa8f3b7a2a36c60eb
X-GitHub-Login: pezewever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../g15daemon/libg15render-implicit-decls.patch   | 15 +++++++++++++++
 pkgs/by-name/g1/g15daemon/package.nix             |  4 ++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/g1/g15daemon/libg15render-implicit-decls.patch

diff --git a/pkgs/by-name/g1/g15daemon/libg15render-implicit-decls.patch b/pkgs/by-name/g1/g15daemon/libg15render-implicit-decls.patch
new file mode 100644
index 000000000000..2636789f3fa5
--- /dev/null
+++ b/pkgs/by-name/g1/g15daemon/libg15render-implicit-decls.patch
@@ -0,0 +1,15 @@
+diff --git a/pixel.c b/pixel.c
+
+--- a/pixel.c
++++ b/pixel.c
+@@ -19,6 +19,10 @@
+ #include <fcntl.h>
+ #include "libg15render.h"
+
++#include <math.h>
++#include <stdlib.h>
++#include <unistd.h>
++
+ void
+ swap (int *x, int *y)
+ {
diff --git a/pkgs/by-name/g1/g15daemon/package.nix b/pkgs/by-name/g1/g15daemon/package.nix
index 5f01cd57a2cf..09088443deca 100644
--- a/pkgs/by-name/g1/g15daemon/package.nix
+++ b/pkgs/by-name/g1/g15daemon/package.nix
@@ -47,6 +47,10 @@ let
       sha256 = "03yjb78j1fnr2fwklxy54sdljwi0imvp29m8kmwl9v0pdapka8yj";
     };
 
+    patches = [
+      ./libg15render-implicit-decls.patch
+    ];
+
     buildInputs = [ libg15 ];
 
     enableParallelBuilding = true;
