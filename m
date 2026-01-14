From: "bahrom04" <bahrom04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: poedit
Date: Wed, 14 Jan 2026 11:12:48 +0000
Message-ID: <480007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480007
X-GitHub-Login: bahrom04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Added this poedit  then rebuild system
```nix
environment = {
    systemPackages = [pkgs.poedit] # version: 3.6.2 
 }
```
`sudo nixos-rebuild switch --flake .#hostname`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318342120/nixlog/2

### Relevant log output
```console
error: Cannot build '/nix/store/1b4yfv00f2m33z511dxnnkkxp3vxcyp6-poedit-3.6.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ys1mqrkvawk37axr1csk6xyvhs5p78rg-poedit-3.6.2
       Last 25 log lines:
       > In file included from concurrency.h:52,
       >                  from customcontrols.h:30,
       >                  from propertiesdlg.cpp:57:
       > /nix/store/pr774sq5a9alvgrm8i4hwbzc0m4f39vb-boost-1.87.0-dev/include/boost/thread/future.hpp: In member function 'boost::detail::run_it<FutureExecutorContinuationSharedState>& boost::detail::run_it<FutureExecutorContinuationSharedState>::operator=(boost::detail::run_it<FutureExecutorContinuationSharedState>&&)':
       > /nix/store/pr774sq5a9alvgrm8i4hwbzc0m4f39vb-boost-1.87.0-dev/include/boost/thread/future.hpp:4671:19: error: 'struct boost::detail::run_it<FutureExecutorContinuationSharedState>' has no member named 'that'; did you mean 'that_'? [-Wtemplate-body]
       >  4671 |           that_=x.that;
       >       |                   ^~~~
       >       |                   that_
       > make[1]: *** [Makefile:769: prefsdlg.o] Error 1
       > In file included from ./concurrency.h:52,
       >                  from tm/suggestions.h:35,
       >                  from sidebar.h:39,
       >                  from sidebar.cpp:26:
       > /nix/store/pr774sq5a9alvgrm8i4hwbzc0m4f39vb-boost-1.87.0-dev/include/boost/thread/future.hpp: In member function 'boost::detail::run_it<FutureExecutorContinuationSharedState>& boost::detail::run_it<FutureExecutorContinuationSharedState>::operator=(boost::detail::run_it<FutureExecutorContinuationSharedState>&&)':
       > /nix/store/pr774sq5a9alvgrm8i4hwbzc0m4f39vb-boost-1.87.0-dev/include/boost/thread/future.hpp:4671:19: error: 'struct boost::detail::run_it<FutureExecutorContinuationSharedState>' has no member named 'that'; did you mean 'that_'? [-Wtemplate-body]
       >  4671 |           that_=x.that;
       >       |                   ^~~~
       >       |                   that_
       > make[1]: *** [Makefile:769: propertiesdlg.o] Error 1
       > make[1]: *** [Makefile:769: edapp.o] Error 1
       > make[1]: *** [Makefile:769: recent_files.o] Error 1
       > make[1]: *** [Makefile:769: catalog.o] Error 1
       > make[1]: *** [Makefile:769: sidebar.o] Error 1
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:488: all-recursive] Error 1
       For full logs, run:
         nix log /nix/store/1b4yfv00f2m33z511dxnnkkxp3vxcyp6-poedit-3.6.2.drv
error: Cannot build '/nix/store/dgr4vfxb5y5qcd1iyhyvpx39k4c86d6y-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/s9k1x8qp39y51z8d8maxlj1nbhzcxk4s-system-path
error: Cannot build '/nix/store/68pyj00752nyclgivrkl6471ac4grwpy-nixos-system-matax-26.05.20260111.ffbc9f8.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/21j84jlw5l0mqr6qsdaq829ps5aa2g5r-nixos-system-matax-26.05.20260111.ffbc9f8
```
### Additional context

I can not rebuild poedit 3.6.2 on nixos-unstable branch and hydra fails too.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/i77jvi0qh4kddj4hraizq1j0c028q05l-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480007
