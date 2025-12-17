From: "Manuel Mendez" <git@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setserial: undrop, adopt and fix build
Date: Wed, 17 Dec 2025 08:08:32 +0000
Message-ID: <471581.patch.975d0d5cea7d@nixpkgs.nixlore.dev>
In-Reply-To: <471581@nixpkgs.nixlore.dev>
References: <471581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471581/commits/975d0d5cea7df448c1cf2023b99bb49ddc2c3082
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f86e8a5dfabdbb4ca5d3da19ed7787139ad604c6)
---
 pkgs/by-name/se/setserial/gcc-fixes.patch | 31 +++++++++++++++++
 pkgs/by-name/se/setserial/package.nix     | 42 +++++++++++++++++++++++
 pkgs/top-level/aliases.nix                |  1 -
 3 files changed, 73 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/se/setserial/gcc-fixes.patch
 create mode 100644 pkgs/by-name/se/setserial/package.nix

diff --git a/pkgs/by-name/se/setserial/gcc-fixes.patch b/pkgs/by-name/se/setserial/gcc-fixes.patch
new file mode 100644
index 000000000000..c9cc7d1b7eec
--- /dev/null
+++ b/pkgs/by-name/se/setserial/gcc-fixes.patch
@@ -0,0 +1,31 @@
+diff --git a/setserial.c b/setserial.c
+index fef6532768..b7cde26ac2 100644
+--- a/setserial.c
++++ b/setserial.c
+@@ -10,11 +10,14 @@
+  * Last modified: [tytso:19940520.0036EDT]
+  */
+ 
++#include <errno.h>
++#include <fcntl.h>
+ #include <stdio.h>
+-#include <fcntl.h>
++#include <stdlib.h>
++#include <string.h>
+ #include <termios.h>
+-#include <string.h>
+-#include <errno.h>
++#include <unistd.h>
++#include <sys/ioctl.h>
+ 
+ #ifdef HAVE_ASM_IOCTLS_H
+ #include <asm/ioctls.h>
+@@ -714,7 +717,7 @@
+ 	exit(1);
+ }
+ 
+-main(int argc, char **argv)
++int main(int argc, char **argv)
+ {
+ 	int	get_flag = 0, wild_intr_flag = 0;
+ 	int	c;
diff --git a/pkgs/by-name/se/setserial/package.nix b/pkgs/by-name/se/setserial/package.nix
new file mode 100644
index 000000000000..fa873f457a5a
--- /dev/null
+++ b/pkgs/by-name/se/setserial/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  groff,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "setserial";
+  version = "2.17";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/setserial/${pname}-${version}.tar.gz";
+    sha256 = "0jkrnn3i8gbsl48k3civjmvxyv9rbm1qjha2cf2macdc439qfi3y";
+  };
+
+  patches = [ ./gcc-fixes.patch ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    groff
+  ];
+
+  postConfigure = ''
+    substituteInPlace Makefile \
+      --replace-fail /usr/man/ /share/man/ \
+      --replace-fail DESTDIR out
+  '';
+
+  preInstall = ''
+    mkdir -p "$out/bin" "$out/share/man/man8"
+  '';
+
+  meta = {
+    description = "Serial port configuration utility";
+    homepage = "https://setserial.sourceforge.net";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.mmlb ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b920753c98f8..99c3d5355966 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1419,7 +1419,6 @@ mapAliases {
   sequoia = throw "'sequoia' has been renamed to/replaced by 'sequoia-sq'"; # Converted to throw 2025-10-27
   serverless = throw "'serverless' has been removed because version 3.x is unmaintained upstream and vulnerable, and version 4.x lacks a suitable binary or source download."; # Added 2025-11-22
   session-desktop-appimage = throw "'session-desktop-appimage' has been renamed to/replaced by 'session-desktop'"; # Converted to throw 2025-10-27
-  setserial = throw "'setserial' has been removed as it had been abandoned upstream"; # Added 2025-05-18
   sexp = throw "'sexp' has been renamed to/replaced by 'sexpp'"; # Converted to throw 2025-10-27
   shadered = throw "shadered has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
   shared_desktop_ontologies = throw "'shared_desktop_ontologies' has been removed as it had been abandoned upstream"; # Added 2025-11-09
