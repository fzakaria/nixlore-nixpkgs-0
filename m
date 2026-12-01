From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gargoyle: 2026.1.1 -> 2026.2
Date: Tue, 01 Dec 2026 06:03:58 +0000
Message-ID: <595956.patch.f250b1457802@nixpkgs.nixlore.dev>
In-Reply-To: <595956@nixpkgs.nixlore.dev>
References: <595956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595956/commits/f250b14578021ddcc9f8c907c7b137ca4c997521
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ga/gargoyle/package.nix          | 25 +----------
 .../plus-cve-2026-131873-131874.patch         | 45 -------------------
 2 files changed, 2 insertions(+), 68 deletions(-)
 delete mode 100644 pkgs/by-name/ga/gargoyle/plus-cve-2026-131873-131874.patch

diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
index 2a23d914d5b8..84138802be47 100644
--- a/pkgs/by-name/ga/gargoyle/package.nix
+++ b/pkgs/by-name/ga/gargoyle/package.nix
@@ -2,8 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
-  fetchDebianPatch,
   cmake,
   pkg-config,
   fluidsynth,
@@ -20,34 +18,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gargoyle";
-  version = "2026.1.1";
+  version = "2026.2";
 
   src = fetchFromGitHub {
     owner = "garglk";
     repo = "garglk";
     tag = finalAttrs.version;
-    hash = "sha256-cBFsxbXQa2xqCwW6Gd90vupAykkHvRjeM5yjA383doQ=";
+    hash = "sha256-dKmo2sGOiYmdkQfbhq3y54JehOTwGwldX1t4bM8DMyY=";
   };
 
-  patches = [
-    (fetchDebianPatch {
-      pname = "gargoyle-free";
-      version = "2023.1+dfsg";
-      debianRevision = "4";
-      patch = "ftbfs_gcc14.patch";
-      hash = "sha256-eMx/RlUpq5Ez+1L8VZo40Y3h2ZKkqiQEmKTlkZRMXnI=";
-    })
-    # Let the Qt interface find its fonts and themes on darwin
-    # https://github.com/garglk/garglk/pull/1047
-    (fetchpatch {
-      url = "https://github.com/garglk/garglk/commit/c47fed652273b4bf24a8443639883855bbc8a97d.patch";
-      hash = "sha256-F1JRCcCY+ZZUBBDwhxobTlFzeRjX+AeL3oxkwQYWzGQ=";
-    })
-    # Backport of the fixes for CVE-2026-131873 and CVE-2026-131874 in the Plus interpreter,
-    # which upstream fixed with a rewrite in https://github.com/garglk/garglk/pull/1041
-    ./plus-cve-2026-131873-131874.patch
-  ];
-
   postPatch = ''
     substituteInPlace garglk/garglk.pc.in \
       --replace-fail "\''${prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
diff --git a/pkgs/by-name/ga/gargoyle/plus-cve-2026-131873-131874.patch b/pkgs/by-name/ga/gargoyle/plus-cve-2026-131873-131874.patch
deleted file mode 100644
index da1d469b8f29..000000000000
--- a/pkgs/by-name/ga/gargoyle/plus-cve-2026-131873-131874.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-From 4698eb09fc6e2337b6719175f39d94e230e83ea8 Mon Sep 17 00:00:00 2001
-From: Rafael Ieda <git@ieda.me>
-Date: Sat, 21 Nov 2026 08:28:59 -0300
-Subject: [PATCH] plus: bounds-check action conditions and stop at EOF before a
- string
-
-Fixes CVE-2026-131873 and CVE-2026-131874. Upstream fixed both in 45385f105b825521bf4296ef8d046fbbdd8dda7f.
----
- terps/plus/loaddatabase.c | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/terps/plus/loaddatabase.c b/terps/plus/loaddatabase.c
-index b50b23d..e708651 100644
---- a/terps/plus/loaddatabase.c
-+++ b/terps/plus/loaddatabase.c
-@@ -205,6 +205,8 @@ lookdeeper:
-     do {
-         c = fgetc(f);
-     } while (c != EOF && isspace((unsigned char)c));
-+    if (c == EOF)
-+        Fatal("EOF in string");
-     if (c != '"') {
-         goto lookdeeper;
-     }
-@@ -738,6 +740,8 @@ static void ReadAction(FILE *f, Action *ap)
-         argcond = argcond & 0x7fff;
-         uint16_t argument = argcond >> 5;
-         uint16_t condition = argcond & 0x1f;
-+        if (condargs + 2 > 1024)
-+            Fatal("Broken database");
-         conditions[condargs++] = condition;
-         conditions[condargs++] = argument;
-         if (condition != 0)
-@@ -1300,6 +1304,8 @@ int LoadDatabaseBinary(void)
-             argcond = argcond & 0x7fff;
-             uint16_t argument = argcond >> 5;
-             uint16_t condition = argcond & 0x1f;
-+            if (condargs + 2 > 1024)
-+                Fatal("Broken database");
-             conditions[condargs++] = condition;
-             conditions[condargs++] = argument;
-             if (condition != 0)
--- 
-2.56.0
-
