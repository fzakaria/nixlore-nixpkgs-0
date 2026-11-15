From: "Friedrich Altheide" <friedrich.altheide@w34you.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] krb5: 1.22.2 -> 1.22.3
Date: Sun, 15 Nov 2026 18:23:33 +0000
Message-ID: <588691.patch.1ed9205af5c4@nixpkgs.nixlore.dev>
In-Reply-To: <588691@nixpkgs.nixlore.dev>
References: <588691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588691/commits/1ed9205af5c4c4146e7ac7d5c10b664aed7ee149
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7bbcf8c4db32fd5e819c088c28c95b4f075bcf61)
---
 pkgs/by-name/kr/krb5/CVE-2026-11850.patch     | 33 ----------
 .../CVE-2026-40355-and-CVE-2026-40356.patch   | 61 -------------------
 pkgs/by-name/kr/krb5/package.nix              | 12 +---
 3 files changed, 3 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/by-name/kr/krb5/CVE-2026-11850.patch
 delete mode 100644 pkgs/by-name/kr/krb5/CVE-2026-40355-and-CVE-2026-40356.patch

diff --git a/pkgs/by-name/kr/krb5/CVE-2026-11850.patch b/pkgs/by-name/kr/krb5/CVE-2026-11850.patch
deleted file mode 100644
index 3c7dde29df3f..000000000000
--- a/pkgs/by-name/kr/krb5/CVE-2026-11850.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 2a5fd83d4436583f2ddc0e193269a4d800ee45c4 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Sebasti=C3=A1n=20Alba?= <sebasjosue84@gmail.com>
-Date: Wed, 8 Apr 2026 18:32:25 -0400
-Subject: [PATCH] Prevent read overrun in libkdb_ldap
-
-In berval2tl_data(), reject inputs of length less than 2 to prevent an
-integer underflow and subsequent read overrun.  (The security impact
-is negligible as the attacker would have to control the KDB LDAP
-server.)
-
-[ghudson@mit.edu: wrote commit message]
-
-ticket: 9206 (new)
-tags: pullup
-target_version: 1.22-next
----
- plugins/kdb/ldap/libkdb_ldap/ldap_principal2.c | 3 +++
- 1 file changed, 3 insertions(+)
-
-diff --git a/src/plugins/kdb/ldap/libkdb_ldap/ldap_principal2.c b/src/plugins/kdb/ldap/libkdb_ldap/ldap_principal2.c
-index 418d253d17..9aa68bacd7 100644
---- a/plugins/kdb/ldap/libkdb_ldap/ldap_principal2.c
-+++ b/plugins/kdb/ldap/libkdb_ldap/ldap_principal2.c
-@@ -80,6 +80,9 @@ getstringtime(krb5_timestamp);
- krb5_error_code
- berval2tl_data(struct berval *in, krb5_tl_data **out)
- {
-+    if (in->bv_len < 2)
-+        return EINVAL;
-+
-     *out = (krb5_tl_data *) malloc (sizeof (krb5_tl_data));
-     if (*out == NULL)
-         return ENOMEM;
diff --git a/pkgs/by-name/kr/krb5/CVE-2026-40355-and-CVE-2026-40356.patch b/pkgs/by-name/kr/krb5/CVE-2026-40355-and-CVE-2026-40356.patch
deleted file mode 100644
index fe37f894fdc4..000000000000
--- a/pkgs/by-name/kr/krb5/CVE-2026-40355-and-CVE-2026-40356.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-From acea6182e46fff3d1d64a3172cdff307b07ca441 Mon Sep 17 00:00:00 2001
-From: Greg Hudson <ghudson@mit.edu>
-Date: Wed, 8 Apr 2026 17:57:59 -0400
-Subject: [PATCH] Fix two NegoEx parsing vulnerabilities
-
-In parse_nego_message(), check the result of the second call to
-vector_base() before dereferencing it.  In parse_message(), check for
-a short header_len to prevent an integer underflow when calculating
-the remaining message length.
-
-Reported by Cem Onat Karagun.
-
-CVE-2026-40355:
-
-In MIT krb5 release 1.18 and later, if an application calls
-gss_accept_sec_context() on a system with a NegoEx mechanism
-registered in /etc/gss/mech, an unauthenticated remote attacker can
-trigger a null pointer dereference, causing the process to terminate.
-
-CVE-2026-40356:
-
-In MIT krb5 release 1.18 and later, if an application calls
-gss_accept_sec_context() on a system with a NegoEx mechanism
-registered in /etc/gss/mech, an unauthenticated remote attacker can
-trigger a read overrun of up to 52 bytes, possibly causing the process
-to terminate.  Exfiltration of the bytes read does not appear
-possible.
-
-(cherry picked from commit 2e75f0d9362fb979f5fc92829431a590a130929f)
-
-ticket: 9205
-version_fixed: 1.22.3
----
- lib/gssapi/spnego/negoex_util.c | 7 ++++++-
- 1 file changed, 6 insertions(+), 1 deletion(-)
-
-diff --git a/lib/gssapi/spnego/negoex_util.c b/src/lib/gssapi/spnego/negoex_util.c
-index edc5462e844..a65238e5730 100644
---- a/lib/gssapi/spnego/negoex_util.c
-+++ b/lib/gssapi/spnego/negoex_util.c
-@@ -253,6 +253,10 @@ parse_nego_message(OM_uint32 *minor, struct k5input *in,
-     offset = k5_input_get_uint32_le(in);
-     count = k5_input_get_uint16_le(in);
-     p = vector_base(offset, count, EXTENSION_LENGTH, msg_base, msg_len);
-+    if (p == NULL) {
-+        *minor = ERR_NEGOEX_INVALID_MESSAGE_SIZE;
-+        return GSS_S_DEFECTIVE_TOKEN;
-+    }
-     for (i = 0; i < count; i++) {
-         extension_type = load_32_le(p + i * EXTENSION_LENGTH);
-         if (extension_type & EXTENSION_FLAG_CRITICAL) {
-@@ -391,7 +395,8 @@ parse_message(OM_uint32 *minor, spnego_gss_ctx_id_t ctx, struct k5input *in,
-     msg_len = k5_input_get_uint32_le(in);
-     conv_id = k5_input_get_bytes(in, GUID_LENGTH);
- 
--    if (in->status || msg_len > token_remaining || header_len > msg_len) {
-+    if (in->status || msg_len > token_remaining ||
-+        header_len < (size_t)(in->ptr - msg_base) || header_len > msg_len) {
-         *minor = ERR_NEGOEX_INVALID_MESSAGE_SIZE;
-         return GSS_S_DEFECTIVE_TOKEN;
-     }
diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index 4e97e9867190..5374f285bcc4 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -34,22 +34,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "krb5";
-  version = "1.22.2";
+  version = "1.22.3";
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://kerberos.org/dist/krb5/${lib.versions.majorMinor finalAttrs.version}/krb5-${finalAttrs.version}.tar.gz";
-    hash = "sha256-MkP/vI6k1Kwi3cfdKh3FTFeHTEBki2D/lwCXY1VOrxM=";
+    hash = "sha256-/pCvhEGtn6mwZLjlMHfO+3gqlvimgnawMdxUrxeJ/ws=";
   };
 
-  patches = [
-    # https://github.com/krb5/krb5/pull/1505
-    ./CVE-2026-11850.patch
-    # https://github.com/krb5/krb5/pull/1506
-    ./CVE-2026-40355-and-CVE-2026-40356.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+  patches = lib.optionals stdenv.hostPlatform.isFreeBSD [
     (fetchpatch {
       name = "fix-missing-ENODATA.patch";
       url = "https://cgit.freebsd.org/ports/plain/security/krb5-122/files/patch-lib_krad_packet.c?id=0501f716c4aff7880fde56e42d641ef504593b7d";
