From: "Quoc Anh Nguyen" <nguyen@qa.id.vn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: disable CoreFoundation in bundled gettext on darwin
Date: Mon, 21 Sep 2026 11:38:16 +0000
Message-ID: <565511.patch.061db4424665@nixpkgs.nixlore.dev>
In-Reply-To: <565511@nixpkgs.nixlore.dev>
References: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511/commits/061db44246659501aa86cf92fee191efdd9f1e90
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled gettext's setlocale() override queries CoreFoundation for
the macOS UI language. CoreFoundation is not fork-safe, so `LANG=C read`
in a forked-but-not-exec'd subshell (as stdenv's isELF/isMachO/isScript
do inside fixup hooks' `find | while` loops) can segfault inside
CFPreferences.

Force the gettext CF probes to "no" instead of passing --disable-nls, so
bash keeps translations and only loses the fallback to the macOS
language setting when no LANG/LC_* is set.

Assisted-by: Claude Code (Opus 5.5)
---
 pkgs/shells/bash/5.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 07726320556e..3063ef22082c 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -128,6 +128,18 @@ lib.warnIf (withDocs != null)
     ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
       "--disable-nls"
     ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # The bundled gettext's setlocale() override queries CoreFoundation
+      # (CFLocaleCopyPreferredLanguages / CFPreferencesCopyAppValue) for the
+      # macOS UI language. CoreFoundation is not fork-safe, so a `VAR=value cmd`
+      # temporary assignment in a forked-but-not-exec'd subshell re-enters
+      # setlocale() on teardown and can fault inside CFPreferences. stdenv's
+      # isELF/isMachO/isScript do exactly that (`LANG=C read ...`) inside the
+      # `find | while` loops fixup hooks use. Disabling only the CF probes keeps
+      # NLS while dropping the CoreFoundation dependency.
+      "gt_cv_func_CFLocaleCopyPreferredLanguages=no"
+      "gt_cv_func_CFPreferencesCopyAppValue=no"
+    ]
     ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
       # /dev/fd is optional on FreeBSD. we need it to work when built on a system
       # with it and transferred to a system without it! This includes linux cross.
