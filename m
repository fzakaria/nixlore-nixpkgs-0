From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnumake: fix "No impure bin sh" patch
Date: Wed, 31 Dec 2025 19:16:04 +0000
Message-ID: <475699.patch.15fa0d00ecf3@nixpkgs.nixlore.dev>
In-Reply-To: <475699@nixpkgs.nixlore.dev>
References: <475699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475699/commits/15fa0d00ecf3202345c66de9fb70811547ce389e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #475670
---
 .../patches/0001-No-impure-bin-sh.patch       | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gnumake/patches/0001-No-impure-bin-sh.patch b/pkgs/development/tools/build-managers/gnumake/patches/0001-No-impure-bin-sh.patch
index 778cb4c20c9d..b553b31d997d 100644
--- a/pkgs/development/tools/build-managers/gnumake/patches/0001-No-impure-bin-sh.patch
+++ b/pkgs/development/tools/build-managers/gnumake/patches/0001-No-impure-bin-sh.patch
@@ -1,4 +1,4 @@
-From b69e3740e68afaec97b9957d40b9c135db87eaab Mon Sep 17 00:00:00 2001
+From 532276a537fbfc08c946c9f808f1b0bb54e16523 Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
 Date: Sat, 24 Apr 2021 10:11:40 +0200
 Subject: [PATCH 1/3] No impure bin sh
@@ -13,12 +13,14 @@ hard-coded has some advantages:
   shells there (bash vs. dash)
 - In the past I had issues with LD_PRELOAD with BEAR, where /bin/sh
   used a different glibc than BEAR which came from my development shell.
+
+Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
 ---
- src/job.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
+ src/job.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
 
 diff --git a/src/job.c b/src/job.c
-index ea885614..8a9bd8e0 100644
+index ea885614..1f26e0e8 100644
 --- a/src/job.c
 +++ b/src/job.c
 @@ -76,7 +76,7 @@ char * vms_strsignal (int status);
@@ -30,6 +32,17 @@ index ea885614..8a9bd8e0 100644
  int batch_mode_shell = 0;
  
  #endif
+@@ -2470,8 +2470,8 @@ child_execute_job (struct childbase *child, int good_stdin, char **argv)
+       nargv[1] = cmd;
+       memcpy (&nargv[2], &argv[1], sizeof (char *) * l);
+ 
+-      while ((r = posix_spawn (&pid, nargv[0], &fa, &attr, nargv,
+-                               child->environment)) == EINTR)
++      while ((r = posix_spawnp (&pid, nargv[0], &fa, &attr, nargv,
++                                child->environment)) == EINTR)
+         ;
+ 
+       free (nargv);
 -- 
-2.44.1
+2.51.2
 
