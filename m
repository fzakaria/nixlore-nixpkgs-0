From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noweb: 2.13 -> unstable-2026-04-19
Date: Sat, 16 May 2026 08:50:00 +0000
Message-ID: <520765.patch.7320379406b3@nixpkgs.nixlore.dev>
In-Reply-To: <520765@nixpkgs.nixlore.dev>
References: <520765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520765/commits/7320379406b3fe34f82c6a0e4a78af0af7e5158a
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noweb doesn't publish updates as version tags since 2023 [^1] although
the codebase is still actively maintained [^2]. The README states:

> NOTE ABOUT VERSION

> Noweb predates Semantic Versioning (semver.org) by more than 20 years.
Aside from bug fixes, all versions 2.x should be compatible.  A change
in x means either that something significant changed or that a
significant number of years elapsed since the previous release.
Minor versions get a suffix a, b, etc.

> Version 2.13 is meant to be the last numbered version; future versions
should be referred to by git commit hash.

[^1]: https://github.com/nrnrnr/noweb/releases
[^2]: https://github.com/nrnrnr/noweb/commits/master/

With the newest version of GCC, building the old 2.13 version fails due
to some failing incomparable pointer checks (-Wincompatible-pointer-types; see below).
This change updates the package to the most recent commit on `master`
(committed April 19th, 2026), for which the build completes
successfully.

Build failure log from Hydra:

```
[...]
ipp.c:92:17: error: initialization of 'char * (*)(void)' from incompatible pointer type 'char * (*)(char *)' [-Wincompatible-pointer-types]
   92 |    { "else",    elsedir },
      |                 ^~~~~~~
ipp.c:92:17: note: (near initialization for 'pplist[4].func')
ipp.c:71:17: note: 'elsedir' declared here
   71 | static  char *  elsedir (char *s);
      |                 ^~~~~~~
ipp.c:93:17: error: initialization of 'char * (*)(void)' from incompatible pointer type 'char * (*)(char *)' [-Wincompatible-pointer-types]
   93 |    { "endif",   endif   },
      |                 ^~~~~
ipp.c:93:17: note: (near initialization for 'pplist[5].func')
ipp.c:72:17: note: 'endif' declared here
   72 | static  char *  endif   (char *s);
      |                 ^~~~~
ipp.c:94:17: error: initialization of 'char * (*)(void)' from incompatible pointer type 'char * (*)(char *)' [-Wincompatible-pointer-types]
   94 |    { "include", include },
      |                 ^~~~~~~
ipp.c:94:17: note: (near initialization for 'pplist[6].func')
ipp.c:74:17: note: 'include' declared here
   74 | static  char *  include (char *s);
      |                 ^~~~~~~
ipp.c:95:17: error: initialization of 'char * (*)(void)' from incompatible pointer type 'char * (*)(char *)' [-Wincompatible-pointer-types]
   95 |    { "line",    setline },
      |                 ^~~~~~~
ipp.c:95:17: note: (near initialization for 'pplist[7].func')
ipp.c:75:17: note: 'setline' declared here
   75 | static  char *  setline (char *s);
      |                 ^~~~~~~
ipp.c:96:17: error: initialization of 'char * (*)(void)' from incompatible pointer type 'char * (*)(char *)' [-Wincompatible-pointer-types]
   96 |    { "error",   errdir  },
[...]
```
---
 pkgs/by-name/no/noweb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/noweb/package.nix b/pkgs/by-name/no/noweb/package.nix
index 1c9f1bb2795e..e05e7494b82b 100644
--- a/pkgs/by-name/no/noweb/package.nix
+++ b/pkgs/by-name/no/noweb/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "noweb";
-  version = "2.13";
+  version = "unstable-2026-04-19";
 
   src = fetchFromGitHub {
     owner = "nrnrnr";
     repo = "noweb";
-    rev = "v${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    sha256 = "sha256-COcWyrYkheRaSr2gqreRRsz9SYRTX2PSl7km+g98ljs=";
+    rev = "81fd4b9a7d3fce2bf3e32ceed8eeee26a9bb6b62";
+    sha256 = "sha256-Oj6MhdnK5Nrig4H+Fxt4Th3tK9fIe8LpTjB9WNkMvM4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
