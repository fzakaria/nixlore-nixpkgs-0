From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lukesmithxyz-st: 0-unstable-2021-08-10 -> 0-unstable-2026-04-09
Date: Thu, 20 Aug 2026 23:12:45 +0000
Message-ID: <554857.patch.fdad9f5e1be5@nixpkgs.nixlore.dev>
In-Reply-To: <554857@nixpkgs.nixlore.dev>
References: <554857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554857/commits/fdad9f5e1be577c4161cc04561bbf96fa653b72c
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LukeSmithxyz/st/compare/e053bd6036331cc7d14f155614aebc20f5371d3a...48b8ee6e181643800fe83353ec554f503020a8fa

Seems to fix the useless calls to git.
---
 .../lukesmithxyz-st/0000-makefile-fix-install.diff | 14 --------------
 pkgs/by-name/lu/lukesmithxyz-st/package.nix        | 11 +++--------
 2 files changed, 3 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/lu/lukesmithxyz-st/0000-makefile-fix-install.diff

diff --git a/pkgs/by-name/lu/lukesmithxyz-st/0000-makefile-fix-install.diff b/pkgs/by-name/lu/lukesmithxyz-st/0000-makefile-fix-install.diff
deleted file mode 100644
index f451297dffa9..000000000000
--- a/pkgs/by-name/lu/lukesmithxyz-st/0000-makefile-fix-install.diff
+++ /dev/null
@@ -1,14 +0,0 @@
-diff -Naur old/Makefile new/Makefile
---- old/Makefile	1969-12-31 21:00:01.000000000 -0300
-+++ new/Makefile	2021-09-06 00:10:26.972466947 -0300
-@@ -40,8 +40,8 @@
- 	rm -rf st-$(VERSION)
- 
- install: st
--	git submodule init
--	git submodule update
-+#	git submodule init
-+#	git submodule update
- 	mkdir -p $(DESTDIR)$(PREFIX)/bin
- 	cp -f st $(DESTDIR)$(PREFIX)/bin
- 	cp -f st-copyout $(DESTDIR)$(PREFIX)/bin
diff --git a/pkgs/by-name/lu/lukesmithxyz-st/package.nix b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
index a1dcecb04661..c79e7fe8aced 100644
--- a/pkgs/by-name/lu/lukesmithxyz-st/package.nix
+++ b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation {
   pname = "lukesmithxyz-st";
-  version = "0-unstable-2021-08-10";
+  version = "0-unstable-2026-04-09";
 
   src = fetchFromGitHub {
     owner = "LukeSmithxyz";
     repo = "st";
-    rev = "e053bd6036331cc7d14f155614aebc20f5371d3a";
-    hash = "sha256-WwjuNxWoeR/ppJxJgqD20kzrn1kIfgDarkTOedX/W4k=";
+    rev = "48b8ee6e181643800fe83353ec554f503020a8fa";
+    hash = "sha256-XFf48+6I3IHcRKGHRJIJb9u2sTKWyuWTb5lN+BILYYc=";
   };
 
   nativeBuildInputs = [
@@ -34,11 +34,6 @@ stdenv.mkDerivation {
     ncurses
   ];
 
-  patches = [
-    # eliminate useless calls to git inside Makefile
-    ./0000-makefile-fix-install.diff
-  ];
-
   installPhase = ''
     runHook preInstall
 
