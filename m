From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] util-linux: 2.41.3 -> 2.42
Date: Sun, 19 Apr 2026 19:33:25 +0000
Message-ID: <511530.patch.89d09b7684cc@nixpkgs.nixlore.dev>
In-Reply-To: <511530@nixpkgs.nixlore.dev>
References: <511530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511530/commits/89d09b7684cc178d6aaa353258264cf667cfdb6a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop a patch that has been merged upstream.
---
 pkgs/by-name/ut/util-linux/package.nix        | 14 +----
 ...m_lastlog2-add-lpam-to-Makemodule.am.patch | 52 -------------------
 2 files changed, 2 insertions(+), 64 deletions(-)
 delete mode 100644 pkgs/by-name/ut/util-linux/pam_lastlog2-add-lpam-to-Makemodule.am.patch

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 9c036d6ba9dc..9306eaeac78c 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -43,11 +43,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "util-linux" + lib.optionalString isMinimal "-minimal";
-  version = "2.41.4";
+  version = "2.42";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/util-linux/v${lib.versions.majorMinor finalAttrs.version}/util-linux-${finalAttrs.version}.tar.xz";
-    hash = "sha256-qMITzAYEiGJgKkKy0pmzQAAfbQXEQHtUnz4DUh34Nog=";
+    hash = "sha256-NFKyYLuqd11udJrDuyIRF4UAP8H0RJcAJcjaJt+nWOk=";
   };
 
   patches = [
@@ -55,16 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     # which isn't valid on NixOS (and a compatibility link on most other modern
     # distros anyway).
     ./rtcwake-search-PATH-for-shutdown.patch
-
-    # pam_lastlog2: link with libpam
-    # see https://github.com/NixOS/nixpkgs/issues/493934
-    ./pam_lastlog2-add-lpam-to-Makemodule.am.patch
-
-    (fetchurl {
-      name = "CVE-2026-3184.patch";
-      url = "https://github.com/util-linux/util-linux/commit/8b29aeb081e297e48c4c1ac53d88ae07e1331984.patch";
-      hash = "sha256-bCITNB/k3CPcAYK4BXYFr1RWOsQ09PpgQw16SDZJES4=";
-    })
   ];
 
   # We separate some of the utilities into their own outputs. This
diff --git a/pkgs/by-name/ut/util-linux/pam_lastlog2-add-lpam-to-Makemodule.am.patch b/pkgs/by-name/ut/util-linux/pam_lastlog2-add-lpam-to-Makemodule.am.patch
deleted file mode 100644
index 3ffb12387bb6..000000000000
--- a/pkgs/by-name/ut/util-linux/pam_lastlog2-add-lpam-to-Makemodule.am.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-From c8e620c6bcd044786c59f822810fc973090dbfa2 Mon Sep 17 00:00:00 2001
-From: Morgan Jones <me@numin.it>
-Date: Mon, 2 Mar 2026 11:03:39 -0800
-Subject: [PATCH] pam_lastlog2: add -lpam to Makemodule.am
-
-If we don't add this, we don't actually link with PAM; compare the
-before and after of `lib/security/pam_lastlog2.so`.
-
-```
-Dynamic section at offset 0x2ce8 contains 31 entries:
-  Tag        Type                         Name/Value
- 0x0000000000000001 (NEEDED)             Shared library: [liblastlog2.so.2]
- 0x0000000000000001 (NEEDED)             Shared library: [libsqlite3.so]
- 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
- 0x000000000000000e (SONAME)             Library soname: [pam_lastlog2.so]
-```
-
-```
-Dynamic section at offset 0x2cd8 contains 32 entries:
-  Tag        Type                         Name/Value
- 0x0000000000000001 (NEEDED)             Shared library: [libpam.so.0]
- 0x0000000000000001 (NEEDED)             Shared library: [liblastlog2.so.2]
- 0x0000000000000001 (NEEDED)             Shared library: [libsqlite3.so]
- 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
- 0x000000000000000e (SONAME)             Library soname: [pam_lastlog2.so]
-```
-
-This causes issues like https://github.com/NixOS/nixpkgs/issues/493934
-where the library has trouble linking with PAM symbols because it is not
-linked.
-
-Signed-off-by: Morgan Jones <me@numin.it>
----
- pam_lastlog2/src/Makemodule.am | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/pam_lastlog2/src/Makemodule.am b/pam_lastlog2/src/Makemodule.am
-index 40d597c58..629930853 100644
---- a/pam_lastlog2/src/Makemodule.am
-+++ b/pam_lastlog2/src/Makemodule.am
-@@ -13,7 +13,7 @@ pam_lastlog2_la_CFLAGS = \
- 
- pam_lastlog2_la_LIBADD = liblastlog2.la
- 
--pam_lastlog2_la_LDFLAGS = $(SOLIB_LDFLAGS) -module -avoid-version -shared
-+pam_lastlog2_la_LDFLAGS = $(SOLIB_LDFLAGS) -lpam -module -avoid-version -shared
- if HAVE_VSCRIPT
- pam_lastlog2_la_LDFLAGS += $(VSCRIPT_LDFLAGS),$(top_srcdir)/pam_lastlog2/src/pam_lastlog2.sym
- endif
--- 
-2.50.1
-
