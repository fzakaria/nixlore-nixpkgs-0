From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/etc: replace symlinks to directories atomically
Date: Fri, 16 Oct 2026 19:22:16 +0000
Message-ID: <574946.patch.d4d0c041e8f8@nixpkgs.nixlore.dev>
In-Reply-To: <574946@nixpkgs.nixlore.dev>
References: <574946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574946/commits/d4d0c041e8f82bcd1c96a58a44f6022bc549857a
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setup-etc.pl tests `-d $target`, which follows symlinks, so every
activation removes /etc/zoneinfo and the other symlinks to directories
before re-creating them. /etc/localtime dangles in that gap. When PID 1
handles the /etc/localtime inotify event there, tzset() falls back to
UTC and calendar timers whose UTC-shifted slot already passed fire
immediately.

rename(2) replaces a symlink even when it points to a directory, so only
remove real directories.

Assisted-by: oh-my-pi (Claude Opus 5.5)
---
 nixos/modules/system/etc/setup-etc.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index ea0a38308172..7a3c732504a1 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -102,7 +102,7 @@ sub link {
     $created{$fn} = 1;
 
     # Rename doesn't work if target is directory.
-    if (-l $_ && -d $target) {
+    if (-l $_ && -d $target && ! -l $target) {
         if (isStatic $target) {
             rmtree $target or warn;
         } else {
