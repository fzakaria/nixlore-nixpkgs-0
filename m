From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boxfs: fix build with gcc15
Date: Fri, 10 Apr 2026 04:28:02 +0000
Message-ID: <508519.patch.00629168415d@nixpkgs.nixlore.dev>
In-Reply-To: <508519@nixpkgs.nixlore.dev>
References: <508519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508519/commits/00629168415dcbcbf31009687d248f3579fcfae7
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boxfs/package.nix       |  1 +
 pkgs/by-name/bo/boxfs/use-stdbool.patch | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/bo/boxfs/use-stdbool.patch

diff --git a/pkgs/by-name/bo/boxfs/package.nix b/pkgs/by-name/bo/boxfs/package.nix
index cd5b2af099b6..2d9ca8313878 100644
--- a/pkgs/by-name/bo/boxfs/package.nix
+++ b/pkgs/by-name/bo/boxfs/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation {
   patches = [
     ./work-around-API-borkage.patch
     ./libapp-include-ctype.diff
+    ./use-stdbool.patch
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/bo/boxfs/use-stdbool.patch b/pkgs/by-name/bo/boxfs/use-stdbool.patch
new file mode 100644
index 000000000000..9177886eadc3
--- /dev/null
+++ b/pkgs/by-name/bo/boxfs/use-stdbool.patch
@@ -0,0 +1,18 @@
+diff --git a/tmp/orig_base.h b/libapp/libapp/base.h
+index 7d8abdb..2f42b03 100644
+--- a/tmp/orig_base.h
++++ b/libapp/libapp/base.h
+@@ -1,12 +1,7 @@
+ #ifndef APP_BASE_H
+ #define APP_BASE_H
+ 
+-#ifndef __cplusplus
+-typedef enum {
+-        false = 0,
+-        true = 1
+-} bool;
+-#endif
++#include <stdbool.h>
+ 
+ #define ASSERT(clause) if( !clause) { fprintf(stderr, "Assertion '%s' failed at %s:%d\n", #clause, __FILE__, __LINE__ ); exit(-1); }
+ 
