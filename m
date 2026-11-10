From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcsync: fix build
Date: Tue, 10 Nov 2026 08:13:50 +0000
Message-ID: <585988.patch.cfc73dc81639@nixpkgs.nixlore.dev>
In-Reply-To: <585988@nixpkgs.nixlore.dev>
References: <585988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585988/commits/cfc73dc816397c392ab42f3ff22760d0e803ad6c
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcsync/include-stdio.patch | 12 ++++++++++++
 pkgs/by-name/lc/lcsync/package.nix         |  1 +
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/lc/lcsync/include-stdio.patch

diff --git a/pkgs/by-name/lc/lcsync/include-stdio.patch b/pkgs/by-name/lc/lcsync/include-stdio.patch
new file mode 100644
index 000000000000..69d2a427fef4
--- /dev/null
+++ b/pkgs/by-name/lc/lcsync/include-stdio.patch
@@ -0,0 +1,12 @@
+diff --git a/src/sec.c b/src/sec.c
+index 45dd649..12c5485 100644
+--- a/src/sec.c
++++ b/src/sec.c
+@@ -7,6 +7,7 @@
+ #include <errno.h>
+ #include <fcntl.h>
+ #include <grp.h>
++#include <stdio.h>
+ #include <string.h>
+ #include <termios.h>
+ #include <unistd.h>
diff --git a/pkgs/by-name/lc/lcsync/package.nix b/pkgs/by-name/lc/lcsync/package.nix
index aceffbec5de7..5bda79a1cf69 100644
--- a/pkgs/by-name/lc/lcsync/package.nix
+++ b/pkgs/by-name/lc/lcsync/package.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "v${finalAttrs.version}";
     hash = "sha256-KirMifJ5Mc3WXuIZjFv6ZIzpz/bjGHMU2jnRGGQ2w/I=";
   };
+  patches = [ ./include-stdio.patch ];
   buildInputs = [
     lcrq
     librecast
