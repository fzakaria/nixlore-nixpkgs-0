From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] epiphany: 51.rc -> 51.0
Date: Thu, 03 Sep 2026 11:49:49 +0000
Message-ID: <559510.patch.d3f1967692dc@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/d3f1967692dc50da8ff6086db5e8e86ddef7f4a6
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/epiphany/-/compare/51.rc...51.0
---
 pkgs/by-name/ep/epiphany/CVE-2026-18487.patch | 85 -------------------
 pkgs/by-name/ep/epiphany/package.nix          | 12 +--
 2 files changed, 2 insertions(+), 95 deletions(-)
 delete mode 100644 pkgs/by-name/ep/epiphany/CVE-2026-18487.patch

diff --git a/pkgs/by-name/ep/epiphany/CVE-2026-18487.patch b/pkgs/by-name/ep/epiphany/CVE-2026-18487.patch
deleted file mode 100644
index 82524eee8fa0..000000000000
--- a/pkgs/by-name/ep/epiphany/CVE-2026-18487.patch
+++ /dev/null
@@ -1,85 +0,0 @@
-From cecdea95801630c87ef1cc502437fedc608631bd Mon Sep 17 00:00:00 2001
-From: Michael Catanzaro <mcatanzaro@gnome.org>
-Date: Fri, 10 Jul 2026 08:55:09 -0500
-Subject: [PATCH] Fix address bar spoofing when userinfo contains : character
-
-Our algorithm for finding the host component of the URL without using a
-URL parser is easily defeated by a colon in the userinfo section.
-Tighten this up.
-
-It's a real shame that we cannot use a normal URL parser here. But the
-goal is to return a pointer into the original string, without mutating
-it, so that's not an option.
-
-Fixes #2897
-
-
-(cherry picked from commit 0dde1d369458ac5c44b74b5ad3c433f825f6f8af)
-
-Co-authored-by: Michael Catanzaro <mcatanzaro@gnome.org>
----
- lib/ephy-uri-helpers.c        |  7 ++++---
- tests/ephy-uri-helpers-test.c | 16 +++++++++++++++-
- 2 files changed, 19 insertions(+), 4 deletions(-)
-
-diff --git a/lib/ephy-uri-helpers.c b/lib/ephy-uri-helpers.c
-index aa11edb43..a67005741 100644
---- a/lib/ephy-uri-helpers.c
-+++ b/lib/ephy-uri-helpers.c
-@@ -96,11 +96,12 @@ ephy_uri_get_base_domain (const char *hostname)
- static const char *
- get_first_colon_after_host (const char *authority_start)
- {
--  const char *search_start = authority_start;
-+  const char *userinfo_end = strchr (authority_start, '@');
-+  const char *search_start = userinfo_end ? userinfo_end + 1 : authority_start;
- 
-   /* Skip colons in IPv6 addresses */
--  if (authority_start[0] == '[') {
--    const char *bracket_close = strchr (authority_start, ']');
-+  if (search_start[0] == '[') {
-+    const char *bracket_close = strchr (search_start, ']');
-     if (bracket_close)
-       search_start = bracket_close;
-   }
-diff --git a/tests/ephy-uri-helpers-test.c b/tests/ephy-uri-helpers-test.c
-index daf5b7180..b800419db 100644
---- a/tests/ephy-uri-helpers-test.c
-+++ b/tests/ephy-uri-helpers-test.c
-@@ -30,12 +30,25 @@ test_ephy_uri_decode (void)
- 
-   result = ephy_uri_decode ("https://ja.wikipedia.org/wiki/%E3%83%A1%E3%82%A4%E3%83%B3%E3%83%9A%E3%83%BC%E3%82%B8");
-   g_assert_cmpstr (result, ==, "https://ja.wikipedia.org/wiki/メインページ");
--
-   g_clear_pointer (&result, g_free);
-+
-   result = ephy_uri_decode ("https://xn--9dbaqfu.xn--4dbrk0ce/");
-   g_assert_cmpstr (result, ==, "https://כולנו.ישראל/");
- }
- 
-+static void
-+test_ephy_uri_get_decoded_host (void)
-+{
-+  g_autofree char *result = NULL;
-+
-+  result = ephy_uri_get_decoded_host ("https://example.com:80@www.gnome.org/");
-+  g_assert_cmpstr (result, ==, "www.gnome.org");
-+  g_clear_pointer (&result, g_free);
-+
-+  result = ephy_uri_get_decoded_host ("https://[::1]:8080/");
-+  g_assert_cmpstr (result, ==, "[::1]");
-+}
-+
- int
- main (int   argc,
-       char *argv[])
-@@ -45,6 +58,7 @@ main (int   argc,
-   g_test_init (&argc, &argv, NULL);
- 
-   g_test_add_func ("/lib/ephy-uri-helpers/decode", test_ephy_uri_decode);
-+  g_test_add_func ("/lib/ephy-uri-helpers/get-decoded-host", test_ephy_uri_get_decoded_host);
- 
-   ret = g_test_run ();
- 
--- 
-GitLab
diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 2ca546248041..8faa02364a08 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -5,7 +5,6 @@
   meson,
   ninja,
   gettext,
-  fetchpatch,
   fetchurl,
   pkg-config,
   gtk4,
@@ -41,20 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "epiphany";
-  version = "51.rc";
+  version = "51.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/epiphany/${lib.versions.major finalAttrs.version}/epiphany-${finalAttrs.version}.tar.xz";
-    hash = "sha256-FNWFwPpQmgifUqlWIZkswvn+xPvWDUpseUt/lOc7vQw=";
+    hash = "sha256-q68zV2RiAwxlu5Y6VjAKd4bn11g08ckKnf/ahzg1wz0=";
   };
 
-  patches = [
-    # Remove when updating to 51.0
-    # Upstream issue: https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897
-    # Upstream PR: https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2123
-    ./CVE-2026-18487.patch
-  ];
-
   nativeBuildInputs = [
     blueprint-compiler
     desktop-file-utils
