From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epiphany: fix CVE-2026-18487
Date: Sat, 08 Aug 2026 15:31:22 +0000
Message-ID: <550517.patch.e9407b6bf6f0@nixpkgs.nixlore.dev>
In-Reply-To: <550517@nixpkgs.nixlore.dev>
References: <550517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550517/commits/e9407b6bf6f0fb0b0b3ec35a7e5909cf638bc2a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/advisories/GHSA-5w7g-jqwx-788x

Upstream issue: https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897
Upstream PR: https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2123

(cherry picked from commit f392102c7980fec239c49f3a917fc2721bd763ce)
---
 pkgs/by-name/ep/epiphany/CVE-2026-18487.patch | 85 +++++++++++++++++++
 pkgs/by-name/ep/epiphany/package.nix          | 13 +++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/ep/epiphany/CVE-2026-18487.patch

diff --git a/pkgs/by-name/ep/epiphany/CVE-2026-18487.patch b/pkgs/by-name/ep/epiphany/CVE-2026-18487.patch
new file mode 100644
index 000000000000..82524eee8fa0
--- /dev/null
+++ b/pkgs/by-name/ep/epiphany/CVE-2026-18487.patch
@@ -0,0 +1,85 @@
+From cecdea95801630c87ef1cc502437fedc608631bd Mon Sep 17 00:00:00 2001
+From: Michael Catanzaro <mcatanzaro@gnome.org>
+Date: Fri, 10 Jul 2026 08:55:09 -0500
+Subject: [PATCH] Fix address bar spoofing when userinfo contains : character
+
+Our algorithm for finding the host component of the URL without using a
+URL parser is easily defeated by a colon in the userinfo section.
+Tighten this up.
+
+It's a real shame that we cannot use a normal URL parser here. But the
+goal is to return a pointer into the original string, without mutating
+it, so that's not an option.
+
+Fixes #2897
+
+
+(cherry picked from commit 0dde1d369458ac5c44b74b5ad3c433f825f6f8af)
+
+Co-authored-by: Michael Catanzaro <mcatanzaro@gnome.org>
+---
+ lib/ephy-uri-helpers.c        |  7 ++++---
+ tests/ephy-uri-helpers-test.c | 16 +++++++++++++++-
+ 2 files changed, 19 insertions(+), 4 deletions(-)
+
+diff --git a/lib/ephy-uri-helpers.c b/lib/ephy-uri-helpers.c
+index aa11edb43..a67005741 100644
+--- a/lib/ephy-uri-helpers.c
++++ b/lib/ephy-uri-helpers.c
+@@ -96,11 +96,12 @@ ephy_uri_get_base_domain (const char *hostname)
+ static const char *
+ get_first_colon_after_host (const char *authority_start)
+ {
+-  const char *search_start = authority_start;
++  const char *userinfo_end = strchr (authority_start, '@');
++  const char *search_start = userinfo_end ? userinfo_end + 1 : authority_start;
+ 
+   /* Skip colons in IPv6 addresses */
+-  if (authority_start[0] == '[') {
+-    const char *bracket_close = strchr (authority_start, ']');
++  if (search_start[0] == '[') {
++    const char *bracket_close = strchr (search_start, ']');
+     if (bracket_close)
+       search_start = bracket_close;
+   }
+diff --git a/tests/ephy-uri-helpers-test.c b/tests/ephy-uri-helpers-test.c
+index daf5b7180..b800419db 100644
+--- a/tests/ephy-uri-helpers-test.c
++++ b/tests/ephy-uri-helpers-test.c
+@@ -30,12 +30,25 @@ test_ephy_uri_decode (void)
+ 
+   result = ephy_uri_decode ("https://ja.wikipedia.org/wiki/%E3%83%A1%E3%82%A4%E3%83%B3%E3%83%9A%E3%83%BC%E3%82%B8");
+   g_assert_cmpstr (result, ==, "https://ja.wikipedia.org/wiki/メインページ");
+-
+   g_clear_pointer (&result, g_free);
++
+   result = ephy_uri_decode ("https://xn--9dbaqfu.xn--4dbrk0ce/");
+   g_assert_cmpstr (result, ==, "https://כולנו.ישראל/");
+ }
+ 
++static void
++test_ephy_uri_get_decoded_host (void)
++{
++  g_autofree char *result = NULL;
++
++  result = ephy_uri_get_decoded_host ("https://example.com:80@www.gnome.org/");
++  g_assert_cmpstr (result, ==, "www.gnome.org");
++  g_clear_pointer (&result, g_free);
++
++  result = ephy_uri_get_decoded_host ("https://[::1]:8080/");
++  g_assert_cmpstr (result, ==, "[::1]");
++}
++
+ int
+ main (int   argc,
+       char *argv[])
+@@ -45,6 +58,7 @@ main (int   argc,
+   g_test_init (&argc, &argv, NULL);
+ 
+   g_test_add_func ("/lib/ephy-uri-helpers/decode", test_ephy_uri_decode);
++  g_test_add_func ("/lib/ephy-uri-helpers/get-decoded-host", test_ephy_uri_get_decoded_host);
+ 
+   ret = g_test_run ();
+ 
+-- 
+GitLab
diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 5c44547f0e83..04542f042fd5 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   gettext,
+  fetchpatch,
   fetchurl,
   pkg-config,
   gtk4,
@@ -46,6 +47,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Hib5kB8PCL/pQ6pwFjyVMzTH7D1K78jTVOipwUCzNKc=";
   };
 
+  patches = [
+    # Required for `CVE-2026-18487.patch` to apply
+    (fetchpatch {
+      name = "fix-ipv6-address-prettification.patch";
+      url = "https://gitlab.gnome.org/GNOME/epiphany/-/commit/e63bfdc7f117c9b60ea54b5760363ab256b9ff2b.patch";
+      hash = "sha256-9m8R5GUOBCm3xDXVHBDrV/HbjfIDL+D3wUGkkqc4RmA==";
+    })
+    # Upstream issue: https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897
+    # Upstream PR: https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2123
+    ./CVE-2026-18487.patch
+  ];
+
   nativeBuildInputs = [
     blueprint-compiler
     desktop-file-utils
