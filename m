From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: fix for non-musl
Date: Sun, 02 Nov 2025 23:43:54 +0000
Message-ID: <457933.patch.850de4cf1513@nixpkgs.nixlore.dev>
In-Reply-To: <457933@nixpkgs.nixlore.dev>
References: <457933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457933/commits/850de4cf15134093363c4a37b33ec8382db1e677
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/pull/457908#issuecomment-3478458878
---
 pkgs/by-name/va/valgrind/package.nix          |  3 +++
 pkgs/by-name/va/valgrind/stdint_include.patch | 12 ++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/va/valgrind/stdint_include.patch

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 135d600fd03a..2543d34b8288 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
       hash = "sha256-Ifsg3Hr78umZR5nwy9DOY8bB59wp8EtV+fYm+h8sk9k=";
     })
 
+    # above patch is missing an stdint include on non-musl
+    ./stdint_include.patch
+
     # Fix build on armv7l.
     # see also https://bugs.kde.org/show_bug.cgi?id=454346
     (fetchpatch {
diff --git a/pkgs/by-name/va/valgrind/stdint_include.patch b/pkgs/by-name/va/valgrind/stdint_include.patch
new file mode 100644
index 000000000000..047848da8c46
--- /dev/null
+++ b/pkgs/by-name/va/valgrind/stdint_include.patch
@@ -0,0 +1,12 @@
+diff --git a/none/tests/linux/getdents_filter.c b/none/tests/linux/getdents_filter.c
+index 361659f51..98519a31d 100644
+--- a/none/tests/linux/getdents_filter.c
++++ b/none/tests/linux/getdents_filter.c
+@@ -3,6 +3,7 @@
+ #define _GNU_SOURCE
+ #include <stdio.h>
+ #include <stdlib.h>
++#include <stdint.h>
+ #include <unistd.h>
+ #include <dirent.h>
+ #include <errno.h>
