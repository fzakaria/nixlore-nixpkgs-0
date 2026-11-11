From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd.makefs: fix build on Linux
Date: Wed, 11 Nov 2026 16:43:30 +0000
Message-ID: <586808.patch.9366f03996bb@nixpkgs.nixlore.dev>
In-Reply-To: <586808@nixpkgs.nixlore.dev>
References: <586808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586808/commits/9366f03996bb46244587a99c5530b7a4251a6aa1
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: since "use OpenBSD system headers", the shim headers `util.h` and `sys/endian.h` forward to the system headers with `#include_next`, which do not exist with glibc.

Fix: forward only on OpenBSD; use glibc's `<endian.h>` for `sys/endian.h` elsewhere. `util.h` is not needed there, `compat.h` already provides `scan_scaled`.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch
index 2aa27f75493c..241a1c77f2fc 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch
@@ -230,8 +230,12 @@ new file mode 100644
 index 00000000000..be462c1715e
 --- /dev/null
 +++ b/usr.sbin/makefs/include/sys/endian.h
-@@ -0,0 +1 @@
+@@ -0,0 +1,5 @@
++#ifdef __OpenBSD__
 +#include_next <sys/endian.h>
++#else
++#include <endian.h>
++#endif
 diff --git a/usr.sbin/makefs/include/sys/uuid.h b/usr.sbin/makefs/include/sys/uuid.h
 new file mode 100644
 index 00000000000..7c2abace377
@@ -268,8 +272,10 @@ new file mode 100644
 index 00000000000..99058c68b50
 --- /dev/null
 +++ b/usr.sbin/makefs/include/util.h
-@@ -0,0 +1 @@
+@@ -0,0 +1,3 @@
++#ifdef __OpenBSD__
 +#include_next <util.h>
++#endif
 diff --git a/usr.sbin/makefs/makefs.c b/usr.sbin/makefs/makefs.c
 index af39605d996..10d86fa10e2 100644
 --- a/usr.sbin/makefs/makefs.c
