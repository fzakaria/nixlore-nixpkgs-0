From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] help2man: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:14 +0000
Message-ID: <447520.patch.d27222112c6b@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/d27222112c6b7af2fce7cf69f98cb43419d7f8c3
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/help2man/1.40.4-cygwin-nls.patch | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/help2man/1.40.4-cygwin-nls.patch b/pkgs/by-name/he/help2man/1.40.4-cygwin-nls.patch
index 82f8cf1cb37b..87591181983a 100644
--- a/pkgs/by-name/he/help2man/1.40.4-cygwin-nls.patch
+++ b/pkgs/by-name/he/help2man/1.40.4-cygwin-nls.patch
@@ -11,16 +11,17 @@ that we're trying to help2man).
 
 --- help2man-1.46.5/Makefile.in	2014-10-09 13:03:01.000000000 +0200
 +++ help2man-1.46.5/Makefile.in	2015-05-12 14:46:52.995521900 +0200
-@@ -76,7 +76,8 @@
-        fi
+@@ -76,8 +76,9 @@
+ 	fi
 
- install_preload: install_dirs preload
+ install_preload: preload
+ 	$(MKINSTALLDIRS) $(DESTDIR)$(pkglibdir)
 -	$(INSTALL_PROGRAM) $(preload).so $(DESTDIR)$(pkglibdir)
 +	$(INSTALL_PROGRAM) lib/cygintl-9.dll $(DESTDIR)$(pkglibdir)
 +	ln -sf cygintl-9.dll $(DESTDIR)$(pkglibdir)/$(preload).so
 
- install_l10n: install_dirs msg_l10n man_l10n info_l10n
-        set -e; \
+ install_l10n: msg_l10n man_l10n info_l10n
+ 	set -e; \
 @@ -144,7 +146,9 @@
 
  preload: $(preload).so
