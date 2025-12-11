From: "Calvin Loncaric" <marvinx03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix CVS on Darwin
Date: Thu, 11 Dec 2025 21:20:10 +0000
Message-ID: <469976.patch.800b0b62a666@nixpkgs.nixlore.dev>
In-Reply-To: <469976@nixpkgs.nixlore.dev>
References: <469976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469976/commits/800b0b62a6665237d07f38977eb4780b92411de1
X-GitHub-Login: Calvin-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, invocations of CVS (and by extension `fetchcvs`) usually die
immediately on Darwin with

    cvs [checkout aborted]: received abort signal

The root cause is a Homebrew patch that is incompatible with the Debian
patchset.  Currently nixpkgs pulls in both.  This commit fixes the
problem by removing the Homebrew patch.

This is the Homebrew patch:

    --- a/lib/vasnprintf.c  2017-01-01 00:00:00.000000000 -0000
    +++ b/lib/vasnprintf.c  2017-01-01 00:00:00.000000000 -0000
    @@ -558,11 +558,13 @@
              }
            *p = dp->conversion;
     #if USE_SNPRINTF
    +# if ! (defined __APPLE__ && defined __MACH__)
            p[1] = '%';
            p[2] = 'n';
            p[3] = '\0';
    -#else
    +# else
            p[1] = '\0';
    +# endif
     #endif

            /* Construct the arguments for calling snprintf or sprintf.  */

A close inspection reveals that the patch misbehaves when
`USE_SNPRINTF == 0`:

 - Without the patch, the line `p[1] = '\0';` would run.
 - With the patch, the entire block is skipped, and no 0 byte is
   written anywhere!

The patch normally works because on Darwin `USE_SNPRINTF == 1`.  But
the Debian patchset hard-codes `USE_SNPRINTF == 0`:

    +#if 0
    +/* disabled for security reasons, to avoid having %n in writable memory */
     # define USE_SNPRINTF (HAVE_DECL__SNPRINTF || HAVE_SNPRINTF)
    +#else
    +# define USE_SNPRINTF 0
    +#endif

All this is to say that we don't need both patches.  The Debian
patchset alone suffices.
---
 pkgs/by-name/cv/cvs/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/cv/cvs/package.nix b/pkgs/by-name/cv/cvs/package.nix
index 47c4c2f888c7..531bd454362c 100644
--- a/pkgs/by-name/cv/cvs/package.nix
+++ b/pkgs/by-name/cv/cvs/package.nix
@@ -24,10 +24,6 @@ stdenv.mkDerivation {
 
   patches = [
     ./getcwd-chroot.patch
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/Homebrew/formula-patches/24118ec737c7/cvs/vasnprintf-high-sierra-fix.diff";
-      sha256 = "1ql6aaia7xkfq3vqhlw5bd2z2ywka82zk01njs1b2szn699liymg";
-    })
     # Debian Patchset,
     # contains patches for CVE-2017-12836 and CVE-2012-0804 among other things
     (fetchurl {
