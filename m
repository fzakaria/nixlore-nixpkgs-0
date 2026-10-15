From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gitMinimal when cross-compiling to targets that don't have working rust/cargo packages
Date: Thu, 15 Oct 2026 09:01:14 +0000
Message-ID: <574360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574360
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Attempt to instantiate `pkgsArocc.gitMinimal`.  On nixpkgs-unstable, this instantiates.  On staging, this fails due to `gitMinimal` requiring `cargo`, and `cargo` being broken in `pkgsArocc`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
$ git switch --detach f4971bab7600 && # staging
> git clean -dffx &&
> nix-instantiate -A pkgsArocc.gitMinimal
HEAD is now at f4971bab7600 curlMinimal: 8.22.0 -> 8.23.0 (#574057)
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'git-minimal-x86_64-unknown-linux-gnu-2.56.0'
         whose name attribute is located at /home/adam/vcs/nixpkgs3/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'nativeBuildInputs' of derivation 'git-minimal-x86_64-unknown-linux-gnu-2.56.0'
         at /home/adam/vcs/nixpkgs3/pkgs/stdenv/generic/make-derivation.nix:719:11:
          718|           depsBuildBuild = buildBuildOutputs;
          719|           nativeBuildInputs = buildHostOutputs;
             |           ^
          720|           depsBuildTarget = buildTargetOutputs;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'cargo-1.99.0' in /home/adam/vcs/nixpkgs3/pkgs/development/compilers/rust/cargo.nix:127 because it has problems:
       - broken: This package is broken.

       See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
       To allow evaluation regardless, use:
       - Nixpkgs import: import nixpkgs { config = <below code>; }
       - NixOS: nixpkgs.config = <below code>;
       - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

         {
           problems.handlers = {
             cargo.broken = "warn"; # or "ignore"
           };
         }



$ git switch --detach 8edc0c72e3a3 && # nixpkgs-unstable
> git clean -dffx && 
> nix-instantiate -A pkgsArocc.gitMinimal
Previous HEAD position was f4971bab7600 curlMinimal: 8.22.0 -> 8.23.0 (#574057)
HEAD is now at 8edc0c72e3a3 go-hass-agent: 14.16.0 -> 14.17.0 (#571632)
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/jl73r5rcy2vwynl2y8ji0jf8lcfawidw-git-minimal-x86_64-unknown-linux-gnu-2.55.0.drv
```
### Additional context

The immediate regression here is because, on staging, `gitMinimal` will try to build with rust support enabled, even though rust support doesn't work under `pkgsArocc`.  It should be possible to mitigate that regression by building `gitMinimal` in this circumstance without rust support; I'm not sure the best way to achieve that (testing `cargo.meta.broken` in the `rustSupport` parameter defaults?), but it's clearly possible.

The more general issue is that, in Git v3, rust support will be required, not merely optional, so disabling rust support won't be viable.  The other options I can see in that circumstance are:

1.  Accept that `pkgsArocc` won't have a working `gitMinimal`, and therefore won't have a working `fetchgit` or any of the other myriad packages that depend on Git.
2.  Resolve whatever's causing `cargo` to be broken in `pkgsArocc`.
3.  Keep Git, at least for key tools like `fetchgit`, pinned to v2 until we can manage one of the other options.
4.  Think of something that's not jumping to my mind.

By default, we'll land on option (1).  If I'm correctly understanding how this all works, that should be fine: the issue is building `pkgsArocc` packages on a host that doesn't use `pkgsArocc` by default (at least going by the test in `cargo.meta.broken`), `pkgsArocc.stdenv` won't have been broken by these changes, and I *think* that means we can create a host that uses arocc and can continue the bootstrap from there.  However, that "if I'm correctly understanding" is a _very_ big caveat, so I'm raising this issue to check it's true and to check whether other interested parties want to handle this differently.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.52, NixOS, 26.11 (Zokor), 26.11.20261010.6510408`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ghasbyyjrmlg6sl7v04hiq8n57kcy9a9-source`

### Notify maintainers

* Git maintainers: @wmertens @kashw2 @me-and @philiptaron @zivarah @balsoft @andir @pyrox0
* Cargo maintainers: @Mic92 @winterqt
* Arocc maintainers: @RossComputerGuy (not sure if you're the right person for `pkgsArocc`-based issues, but you seemed a good place to start…)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/574360
