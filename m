From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] gargoyle: patch CVE-2026-131873 and CVE-2026-131874
Date: Wed, 25 Nov 2026 10:08:13 +0000
Message-ID: <592968.patch.a1ffb5d9073f@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/a1ffb5d9073fcd0736d5de01d5ab24ecb65c19e1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 90dcb057a8df88d7127174bb15ea65abab45a7c5)
---
 pkgs/by-name/ga/gargoyle/package.nix          |  3 ++
 .../plus-cve-2026-131873-131874.patch         | 45 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ga/gargoyle/plus-cve-2026-131873-131874.patch

diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
index 0756e09357ee..fc0e99950749 100644
--- a/pkgs/by-name/ga/gargoyle/package.nix
+++ b/pkgs/by-name/ga/gargoyle/package.nix
@@ -39,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Let the Qt interface find its fonts and themes on darwin
     # https://github.com/garglk/garglk/pull/1047
     ./macos-qt-datadir.patch
+    # Backport of the fixes for CVE-2026-131873 and CVE-2026-131874 in the Plus interpreter,
+    # which upstream fixed with a rewrite in https://github.com/garglk/garglk/pull/1041
+    ./plus-cve-2026-131873-131874.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/ga/gargoyle/plus-cve-2026-131873-131874.patch b/pkgs/by-name/ga/gargoyle/plus-cve-2026-131873-131874.patch
new file mode 100644
index 000000000000..da1d469b8f29
--- /dev/null
+++ b/pkgs/by-name/ga/gargoyle/plus-cve-2026-131873-131874.patch
@@ -0,0 +1,45 @@
+From 4698eb09fc6e2337b6719175f39d94e230e83ea8 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Sat, 21 Nov 2026 08:28:59 -0300
+Subject: [PATCH] plus: bounds-check action conditions and stop at EOF before a
+ string
+
+Fixes CVE-2026-131873 and CVE-2026-131874. Upstream fixed both in 45385f105b825521bf4296ef8d046fbbdd8dda7f.
+---
+ terps/plus/loaddatabase.c | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/terps/plus/loaddatabase.c b/terps/plus/loaddatabase.c
+index b50b23d..e708651 100644
+--- a/terps/plus/loaddatabase.c
++++ b/terps/plus/loaddatabase.c
+@@ -205,6 +205,8 @@ lookdeeper:
+     do {
+         c = fgetc(f);
+     } while (c != EOF && isspace((unsigned char)c));
++    if (c == EOF)
++        Fatal("EOF in string");
+     if (c != '"') {
+         goto lookdeeper;
+     }
+@@ -738,6 +740,8 @@ static void ReadAction(FILE *f, Action *ap)
+         argcond = argcond & 0x7fff;
+         uint16_t argument = argcond >> 5;
+         uint16_t condition = argcond & 0x1f;
++        if (condargs + 2 > 1024)
++            Fatal("Broken database");
+         conditions[condargs++] = condition;
+         conditions[condargs++] = argument;
+         if (condition != 0)
+@@ -1300,6 +1304,8 @@ int LoadDatabaseBinary(void)
+             argcond = argcond & 0x7fff;
+             uint16_t argument = argcond >> 5;
+             uint16_t condition = argcond & 0x1f;
++            if (condargs + 2 > 1024)
++                Fatal("Broken database");
+             conditions[condargs++] = condition;
+             conditions[condargs++] = argument;
+             if (condition != 0)
+-- 
+2.56.0
+
