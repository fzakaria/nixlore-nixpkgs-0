From: "Zahary Karadjov" <zahary@metacraft-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: disable NLS on Darwin
Date: Sun, 15 Nov 2026 23:25:57 +0000
Message-ID: <588798.patch.0454f34e3a35@nixpkgs.nixlore.dev>
In-Reply-To: <588798@nixpkgs.nixlore.dev>
References: <588798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588798/commits/0454f34e3a35f1b0b30956ab95feba5e144213ed
X-GitHub-Login: zah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled libintl's setlocale() calls CFLocaleCopyPreferredLanguages
whenever the locale is reset to the default. Bash does that inside forked
subshells, for example when `$(LC_ALL=C cmd)` restores the ambient
locale, and CoreFoundation is not safe to use after fork() without an
exec(). The child then intermittently dies with SIGSEGV
("crashed on child side of fork pre-exec").

Building without NLS drops the CoreFoundation dependency entirely; bash
then links only libSystem.

Fixes #570561
---
 pkgs/shells/bash/5.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 07726320556e..060fe6b3e436 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -125,7 +125,14 @@ lib.warnIf (withDocs != null)
       "bash_cv_dev_fd=standard"
       "gt_cv_func_printf_posix=yes"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
+    ++ lib.optionals (stdenv.hostPlatform.libc == "musl" || stdenv.hostPlatform.isDarwin) [
+      # On Darwin, the bundled libintl's setlocale() calls
+      # CFLocaleCopyPreferredLanguages whenever the locale is reset to the
+      # default. Bash does that in forked subshells (e.g. when
+      # `$(LC_ALL=C cmd)` restores the locale), and CoreFoundation is not
+      # safe to use after fork() without exec(), so those children
+      # intermittently die with SIGSEGV.
+      # https://github.com/NixOS/nixpkgs/issues/570561
       "--disable-nls"
     ]
     ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
