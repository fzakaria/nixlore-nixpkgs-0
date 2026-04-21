From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] gnugrep: drop dead <libc.h>/<nlist.h> includes on iOS
Date: Tue, 21 Apr 2026 14:27:33 +0000
Message-ID: <512100.patch.cd89896e04e4@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/cd89896e04e4148734211dc2ea88cffd46e19e4d
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnulib stackvma.c macOS arm includes them unused since 2003; iOS does
not ship them. Two-line deletion, no-op on macOS.
---
 .../gnugrep/ios-stackvma-drop-dead-includes.patch  | 14 ++++++++++++++
 pkgs/by-name/gn/gnugrep/package.nix                |  5 ++++-
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gn/gnugrep/ios-stackvma-drop-dead-includes.patch

diff --git a/pkgs/by-name/gn/gnugrep/ios-stackvma-drop-dead-includes.patch b/pkgs/by-name/gn/gnugrep/ios-stackvma-drop-dead-includes.patch
new file mode 100644
index 000000000000..1e2de5ab3218
--- /dev/null
+++ b/pkgs/by-name/gn/gnugrep/ios-stackvma-drop-dead-includes.patch
@@ -0,0 +1,14 @@
+Removing them lets the file compile on iOS
+(where neither header exists) with no behavior change on macOS.
+
+--- a/lib/stackvma.c
++++ b/lib/stackvma.c
+@@ -1363,8 +1363,6 @@
+ 
+ #elif (defined __APPLE__ && defined __MACH__) /* macOS */
+ 
+-#include <libc.h>
+-#include <nlist.h>
+ #include <mach/mach.h>
+ #include <mach/machine/vm_param.h>
+ 
diff --git a/pkgs/by-name/gn/gnugrep/package.nix b/pkgs/by-name/gn/gnugrep/package.nix
index 03b965b7268b..5f4f18716529 100644
--- a/pkgs/by-name/gn/gnugrep/package.nix
+++ b/pkgs/by-name/gn/gnugrep/package.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     # https://lists.gnu.org/archive/html/bug-gnulib/2025-07/msg00021.html
     # Multiple upstream commits squashed with adjustments, see header
     ./gnulib-float-h-tests-port-to-C23-PowerPC-GCC.patch
-  ];
+  ]
+  # dropping these headers fixes gnugrep compile on iOS
+  # where libc.h or nlist.h exist.
+  ++ lib.optional stdenv.hostPlatform.isiOS ./ios-stackvma-drop-dead-includes.patch;
 
   # Some gnulib tests fail
   # - on Musl: https://github.com/NixOS/nixpkgs/pull/228714
