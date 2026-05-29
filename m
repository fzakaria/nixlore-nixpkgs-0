From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskell.packages.ghc912.glib
Date: Fri, 29 May 2026 07:49:35 +0000
Message-ID: <525467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525467
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

The Haskell package `glib` has been broken for quite a while now when compiling with ghc-9.12.x. This issue seems to have been caused by a stdenv update, possibly `gcc`? Trying to build `haskell.packages.ghc912.glib` fails with the following error:

~~~
       > [21 of 21] Compiling System.Glib      ( System/Glib.hs, dist/build/System/Glib.p_o )
       > System/Glib/hsgclosure.c: In function ‘gtk2hs_closure_marshal’:
       > System/Glib/hsgclosure.c:111:48: error:
       >      error: ‘runIO_closure’ undeclared (first use in this function)
       >       111 |     rts_evalIO(&cap, rts_apply(CAP (HaskellObj)runIO_closure, call),&ret);
       >           |                                                ^~~~~~~~~~~~~
       >     |
       > 111 |     rts_evalIO(&cap, rts_apply(CAP (HaskellObj)runIO_closure, call),&ret);
       >     |                                                ^
       >
       > System/Glib/hsgclosure.c:111:48: error:
       >      note: each undeclared identifier is reported only once for each function it appears in
       >     |
       > 111 |     rts_evalIO(&cap, rts_apply(CAP (HaskellObj)runIO_closure, call),&ret);
       >     |                                                ^
       >
       > `gcc' failed in phase `C Compiler'. (Exit code: 1)
~~~

`glib` is a dependency of many other Haskell packages and this issue is pretty serious for users of the GHC 9.12.x package set.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> [21 of 21] Compiling System.Glib      ( System/Glib.hs, dist/build/System/Glib.p_o )
       > System/Glib/hsgclosure.c: In function ‘gtk2hs_closure_marshal’:
       > System/Glib/hsgclosure.c:111:48: error:
       >      error: ‘runIO_closure’ undeclared (first use in this function)
       >       111 |     rts_evalIO(&cap, rts_apply(CAP (HaskellObj)runIO_closure, call),&ret);
       >           |                                                ^~~~~~~~~~~~~
       >     |
       > 111 |     rts_evalIO(&cap, rts_apply(CAP (HaskellObj)runIO_closure, call),&ret);
       >     |                                                ^
       >
       > System/Glib/hsgclosure.c:111:48: error:
       >      note: each undeclared identifier is reported only once for each function it appears in
       >     |
       > 111 |     rts_evalIO(&cap, rts_apply(CAP (HaskellObj)runIO_closure, call),&ret);
       >     |                                                ^
       >
       > `gcc' failed in phase `C Compiler'. (Exit code: 1)
```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.6, NixOS, 26.05 (Yarara), 26.05pre960399.9dcb002ca169`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/simons/src/nixpkgs`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525467
