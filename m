From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] R updates
Date: Fri, 21 Aug 2026 04:50:45 +0000
Message-ID: <552051.rc3827345541@nixpkgs.nixlore.dev>
In-Reply-To: <552051.patch.35c83af8b8c4@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev> <552051.patch.35c83af8b8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051#discussion_r3827345541
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix

This seems to have broken R on macs:
```
/nix/store/szpwxfkbnw35ayiav64w8vxipsf6viwl-bash-5.3p15/bin/bash: line 6:  2857 Trace/BPT trap: 5          R_LIBS_USER=${R_LIBS_USER_IN_R_TESTS:-NULL} LANGUAGE=en LC_ALL=C SRCDIR=. R_DEFAULT_PACKAGES= ../bin/R --vanilla < reg-tests-1e.R > reg-tests-1e.Rout.fail 2>&1
running code in 'reg-tests-1e.R' ... FAILED
==> reg-tests-1e.Rout.fail <==
+   top <- tktoplevel()
+   (ww <- tryCatch(tkpack.slaves(top), warning=identity))
+   if(package_version(tcltk::tclVersion()) >= "8.6")
+       stopifnot(exprs = {
+           inherits(ww, "deprecatedWarning")
+           identical(ww$new, "tkpack.child")
+       })
+   detach("package:tcltk", unload=TRUE)
+ })
Loading required package: tcltk
make[3]: *** [Makefile.common:118: reg-tests-1e.Rout] Error 1
make[3]: Leaving directory '/nix/var/nix/builds/nix-build-R-4.6.1.drv-0/R-4.6.1/tests'
make[2]: *** [Makefile.common:325: test-Reg] Error 2
make[2]: Leaving directory '/nix/var/nix/builds/nix-build-R-4.6.1.drv-0/R-4.6.1/tests'
make[1]: *** [Makefile.common:196: test-all-basics] Error 1
make[1]: Leaving directory '/nix/var/nix/builds/nix-build-R-4.6.1.drv-0/R-4.6.1/tests'
make: *** [Makefile:310: check] Error 2
```
