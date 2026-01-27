From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dbus: fix vendored `getgrouplist` conditional
Date: Tue, 27 Jan 2026 16:24:40 +0000
Message-ID: <484428.patch.372961a73cd7@nixpkgs.nixlore.dev>
In-Reply-To: <484428@nixpkgs.nixlore.dev>
References: <484428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484428/commits/372961a73cd77f6af37ba6af467299057b495edc
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, the vendored implementation of `getgrouplist` is
always used regardless of what is detected and set in `config.h`. The
function signature provided conflicts with the one in the SDK on Darwin.
Moving the condition to make it actually conditional fixes Darwin.
---
 pkgs/by-name/db/dbus/implement-getgrouplist.patch | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/db/dbus/implement-getgrouplist.patch b/pkgs/by-name/db/dbus/implement-getgrouplist.patch
index e3a4a25cb720..d738334b78b3 100644
--- a/pkgs/by-name/db/dbus/implement-getgrouplist.patch
+++ b/pkgs/by-name/db/dbus/implement-getgrouplist.patch
@@ -95,14 +95,15 @@ Without it, only the user's primary group is used in authentication!
 +}
 --- dbus-1.6.8/dbus/dbus-sysdeps-unix.c.orig	2013-02-28 13:08:52.171215237 +0000
 +++ dbus-1.6.8/dbus/dbus-sysdeps-unix.c	2013-02-28 13:13:52.224615146 +0000
-@@ -21,6 +21,10 @@
-  * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301  USA
-  *
-  */
+@@ -26,6 +26,11 @@
+ 
+ #include <config.h>
+ 
 +#ifndef HAVE_GETGROUPLIST
 +#include "getgrouplist.c"
 +#define HAVE_GETGROUPLIST
 +#endif
- 
- #include <config.h>
- 
++
+ #include "dbus-internals.h"
+ #include "dbus-sysdeps.h"
+ #include "dbus-sysdeps-unix.h"
