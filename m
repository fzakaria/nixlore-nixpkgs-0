From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx-doc: update source
Date: Sun, 17 May 2026 15:03:33 +0000
Message-ID: <521271.patch.80f15f204a6c@nixpkgs.nixlore.dev>
In-Reply-To: <521271@nixpkgs.nixlore.dev>
References: <521271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521271/commits/80f15f204a6ce1fa5a0a66a9a42d034eb80fc6bd
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has migrated the repos from mercurial to github
No longer need the google analytics patch as they don't seem
to include it anymore.
---
 .../nginx-doc/exclude-google-analytics.patch  | 29 -------------------
 pkgs/by-name/ng/nginx-doc/package.nix         | 14 ++++-----
 2 files changed, 7 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/ng/nginx-doc/exclude-google-analytics.patch

diff --git a/pkgs/by-name/ng/nginx-doc/exclude-google-analytics.patch b/pkgs/by-name/ng/nginx-doc/exclude-google-analytics.patch
deleted file mode 100644
index c2f3f520c3d1..000000000000
--- a/pkgs/by-name/ng/nginx-doc/exclude-google-analytics.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-Kill google analytics from local documentation.
-
-diff -r bb0a2fbdc886 xslt/ga.xslt
---- a/xslt/ga.xslt	Mon Apr 06 11:17:11 2020 +0100
-+++ b/xslt/ga.xslt	Thu Apr 09 10:29:02 2020 -0400
-@@ -6,23 +6,6 @@
- <xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
- 
- <xsl:template name="ga">
--
--    <script>
--        (function(w, d, s, l, i) {
--            w[l] = w[l] || [];
--            w[l].push({
--                'gtm.start': new Date().getTime(),
--                event: 'gtm.js'
--            });
--            var f = d.getElementsByTagName(s)[0],
--                j = d.createElement(s),
--                dl = l != 'dataLayer' ? '&amp;l=' + l : '';
--            j.async = true;
--            j.src = '//www.googletagmanager.com/gtm.js?id=' + i + dl;
--            f.parentNode.insertBefore(j, f);
--        })(window, document, 'script', 'dataLayer', 'GTM-TPSP33');
--    </script>
--
- </xsl:template>
- 
- </xsl:stylesheet>
diff --git a/pkgs/by-name/ng/nginx-doc/package.nix b/pkgs/by-name/ng/nginx-doc/package.nix
index f662c9696f7b..82ce623bb70b 100644
--- a/pkgs/by-name/ng/nginx-doc/package.nix
+++ b/pkgs/by-name/ng/nginx-doc/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   libxml2,
   libxslt,
-  fetchhg,
+  fetchFromGitHub,
 }:
 
 # Upstream maintains documentation (sources of https://nginx.org) in separate
@@ -14,13 +14,13 @@
 # $out/bin/nginx, but we have no better options.
 stdenv.mkDerivation {
   pname = "nginx-doc-unstable";
-  version = "2022-05-05";
-  src = fetchhg {
-    url = "https://hg.nginx.org/nginx.org";
-    rev = "a3aee2697d4e";
-    sha256 = "029n4mnmjw94h01qalmjgf1c2h3h7wm798xv5knk3padxiy4m28b";
+  version = "0-unstable-2026-05-15";
+  src = fetchFromGitHub {
+    owner = "nginx";
+    repo = "nginx.org";
+    rev = "7884e3ae20269c6aa718dc104c0c578f797e5269";
+    hash = "sha256-ut2LRZg2gyGPbili7XcOH0wZ/nI3ArA2RGWJKcZTBOk=";
   };
-  patches = [ ./exclude-google-analytics.patch ];
   nativeBuildInputs = [
     libxslt
     libxml2
