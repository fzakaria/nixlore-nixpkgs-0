From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openbsd.makefs: use OpenBSD system headers
Date: Fri, 14 Aug 2026 03:42:45 +0000
Message-ID: <552510.patch.3ed3160c0e81@nixpkgs.nixlore.dev>
In-Reply-To: <552510@nixpkgs.nixlore.dev>
References: <552510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552510/commits/3ed3160c0e81775fb5501220454b1354e0626c1f
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forward compatibility headers to the target system headers instead of
shadowing them.

Assisted-by: Codex (GPT-5.6-Sol)
---
 .../bsd/openbsd/pkgs/makefs/compat.patch         | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch
index 6a84536e8c04..2aa27f75493c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/compat.patch
@@ -70,8 +70,9 @@ new file mode 100644
 index 00000000000..8cc830662bd
 --- /dev/null
 +++ b/usr.sbin/makefs/compat.h
-@@ -0,0 +1,71 @@
+@@ -0,0 +1,73 @@
 +#pragma once
++#ifndef __OpenBSD__
 +#include <stdint.h>
 +#include <stddef.h>
 +#include <stdio.h>
@@ -142,6 +143,7 @@ index 00000000000..8cc830662bd
 +		return -1;
 +	}
 +}
++#endif
 diff --git a/usr.sbin/makefs/ffs.c b/usr.sbin/makefs/ffs.c
 index b055c62a598..c99cbfef5a7 100644
 --- a/usr.sbin/makefs/ffs.c
@@ -225,7 +227,11 @@ index 00000000000..f382f87226c
 +#include <bsdroot/sys/sys/disklabel.h>
 diff --git a/usr.sbin/makefs/include/sys/endian.h b/usr.sbin/makefs/include/sys/endian.h
 new file mode 100644
-index 00000000000..e69de29bb2d
+index 00000000000..be462c1715e
+--- /dev/null
++++ b/usr.sbin/makefs/include/sys/endian.h
+@@ -0,0 +1 @@
++#include_next <sys/endian.h>
 diff --git a/usr.sbin/makefs/include/sys/uuid.h b/usr.sbin/makefs/include/sys/uuid.h
 new file mode 100644
 index 00000000000..7c2abace377
@@ -259,7 +265,11 @@ index 00000000000..9ec3e81be3d
 +#include <bsdroot/sys/ufs/ufs/dir.h>
 diff --git a/usr.sbin/makefs/include/util.h b/usr.sbin/makefs/include/util.h
 new file mode 100644
-index 00000000000..e69de29bb2d
+index 00000000000..99058c68b50
+--- /dev/null
++++ b/usr.sbin/makefs/include/util.h
+@@ -0,0 +1 @@
++#include_next <util.h>
 diff --git a/usr.sbin/makefs/makefs.c b/usr.sbin/makefs/makefs.c
 index af39605d996..10d86fa10e2 100644
 --- a/usr.sbin/makefs/makefs.c
