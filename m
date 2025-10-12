From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chez: Use Nixpkgs deps, make more cross-compatible
Date: Sun, 12 Oct 2025 01:34:23 +0000
Message-ID: <444854.c3393811434@nixpkgs.nixlore.dev>
In-Reply-To: <444854@nixpkgs.nixlore.dev>
References: <444854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444854#issuecomment-3393811434
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is breaking for Darwin. I have not had time to really dig into the details, but building e.g. Idris2 against this commit fails with the following error logs (look for `cannot find compatible scheme.boot in search path` which I assume is going to be the best lead in tracking down the problem):
```
matt: ~/staging/nixpkgs (master) $ nix build .#idris2
error: Cannot build '/nix/store/g4a75niwhgcjb8628680bd1vwcv0wckf-idris2-0.7.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/zy2wgrv46s2l639r4fd612slg5vkj7r5-idris2-0.7.0
       Last 25 log lines:
       > # print the list of exports
       > cat support.ss \
       >   | sed -n 's|(define (\?\([^ )]*\).*|\1|p' \
       >     >> support-sep.ss
       > echo ") (import (chezscheme))" >> support-sep.ss
       > # copy the code
       > cat support.ss >> support-sep.ss
       > # close the bracket
       > echo ") ; end of (library)" >> support-sep.ss
       > make[2]: Leaving directory '/nix/var/nix/builds/nix-build-idris2-0.7.0.drv-64481-4224570195/source/support/chez'
       > make[1]: Leaving directory '/nix/var/nix/builds/nix-build-idris2-0.7.0.drv-64481-4224570195/source/support'
       > cannot find compatible scheme.boot in search path
       >   "%x:%x/../lib/csv%v/%m:%x/../../boot/%m"
       > mkdir -p bootstrap-build/idris2_app
       > cp support/c/libidris2_support.dylib bootstrap-build/idris2_app/
       > sed 's/libidris2_support.so/libidris2_support.dylib/g; s|__PREFIX__|/nix/var/nix/builds/nix-build-idris2-0.7.0.drv-64481-4224570195/source/bootstrap-build|g' \
       >    bootstrap/idris2_app/idris2.ss \
       >        > bootstrap-build/idris2_app/idris2-boot.ss
       > /nix/store/j3wkpf582ngf1brv85jbgi1fk6c9lspq-bash-5.3p3/bin/bash ./bootstrap-stage1-chez.sh
       > Bootstrapping SCHEME=scheme IDRIS2_VERSION=0.7.0
       > Building idris2-boot from idris2-boot.ss
       > cannot find compatible scheme.boot in search path
       >   "%x:%x/../lib/csv%v/%m:%x/../../boot/%m"
       > ./bootstrap-stage1-chez.sh: line 18: 64804 Abort trap: 6              ${SCHEME} --script ../bootstrap/compile.ss
       > make: *** [Makefile:251: bootstrap] Error 134
       For full logs, run:
         nix log /nix/store/g4a75niwhgcjb8628680bd1vwcv0wckf-idris2-0.7.0.drv
```

I assume the same is true for other packages that depend on Chez on Darwin platforms.

[EDIT] This is mildly useful information -- running Chez regardless of use case does indeed fail on Darwin (as of this PR's changes):
```
matt: ~/staging/nixpkgs (master) $ nix run .#chez
cannot find compatible scheme.boot in search path
  "%x:%x/../lib/csv%v/%m:%x/../../boot/%m"
zsh: abort      nix run .#chez
```

[EDIT 2] I tracked this issue [here](https://github.com/NixOS/nixpkgs/issues/451203) now as well.
