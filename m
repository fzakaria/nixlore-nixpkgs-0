From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gopls: build failure on darwin systems during versionCheckPhase
Date: Wed, 24 Dec 2025 05:56:00 +0000
Message-ID: <473777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473777
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Attempts to rebuild system that have applications that depend on `gopls` fail to build

### Steps to reproduce

1. `nix run github:NixOS/nixpkgs/9395fe9d12bc930ba6e3f4893f22ac3a6a87655e#gopls --impure`

### Expected behaviour

`gopls` should build on local or pulled from cache.nixos.org on macOS

### Screenshots

_No response_

### Relevant log output

```console
# nh darwin switch
...
...
error: Cannot build '/nix/store/9ziiha04cxm45lsbhw2g65azcsr287a2-gopls-0.21.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/4s7fb36fqfgdhmkjn3p1d4wglcs0avm0-gopls-0.21.0
       Last 19 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ba7p1n83qzxd8jskja9w0yxq639z74fr-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./.
       > Building subPackage ./internal/analysis/modernize/cmd/modernize
       > Running phase: installPhase
       > Running phase: fixupPhase
       > checking for references to /nix/var/nix/builds/nix-28225-2082725265/ in /nix/store/4s7fb36fqfgdhmkjn3p1d4wglcs0avm0-gopls-0.21.0...
       > patching script interpreter paths in /nix/store/4s7fb36fqfgdhmkjn3p1d4wglcs0avm0-gopls-0.21.0
       > stripping (with command strip and flags -S) in  /nix/store/4s7fb36fqfgdhmkjn3p1d4wglcs0avm0-gopls-0.21.0/bin
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 0.21.0 in the output of the command /nix/store/4s7fb36fqfgdhmkjn3p1d4wglcs0avm0-gopls-0.21.0/bin/gopls version
       > 2025/12/23 23:32:14 gopls cannot access its persistent index (disk full?): can't create cache: mkdir /tmp/gopls/90656082: permission denied
       For full logs, run:
         nix log /nix/store/9ziiha04cxm45lsbhw2g65azcsr287a2-gopls-0.21.0.drv
error: Cannot build '/nix/store/15lrwn0a71m13y5p2bx1w3rjs0r10pql-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nsdpv0rmdfx8y248444ncdf15jgzkim7-home-manager-applications
error: Cannot build '/nix/store/hclyyr1zh15w6wwq4yqp0hm9b6nqy0h5-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z7lkk311x3ad5ni3izr65avn019ssyvj-home-manager-fonts
error: Cannot build '/nix/store/53qg3pwap396341psbapiqb2xb9448wz-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qwb18d1ih915y1sbmc6l3yxz6gkjgwcr-home-manager-path

# nix run github:NixOS/nixpkgs/9395fe9d12bc930ba6e3f4893f22ac3a6a87655e#gopls --impure
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: Cannot build '/nix/store/9ziiha04cxm45lsbhw2g65azcsr287a2-gopls-0.21.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/4s7fb36fqfgdhmkjn3p1d4wglcs0avm0-gopls-0.21.0
       Last 19 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ba7p1n83qzxd8jskja9w0yxq639z74fr-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./.
       > Building subPackage ./internal/analysis/modernize/cmd/modernize
       > Running phase: installPhase
       > Running phase: fixupPhase
       > checking for references to /nix/var/nix/builds/nix-31810-2992907985/ in /nix/store/4s7fb36fqfgdhmkjn3p1d4wglcs0avm0-gopls-0.21.0...
       > patching script interpreter paths in /nix/store/4s7fb36fqfgdhmkjn3p1d4wglcs0avm0-gopls-0.21.0
       > stripping (with command strip and flags -S) in  /nix/store/4s7fb36fqfgdhmkjn3p1d4wglcs0avm0-gopls-0.21.0/bin
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 0.21.0 in the output of the command /nix/store/4s7fb36fqfgdhmkjn3p1d4wglcs0avm0-gopls-0.21.0/bin/gopls version
       > 2025/12/23 23:47:51 gopls cannot access its persistent index (disk full?): can't create cache: mkdir /tmp/gopls/90656082: permission denied
       For full logs, run:
         nix log /nix/store/9ziiha04cxm45lsbhw2g65azcsr287a2-gopls-0.21.0.drv
```

### Additional context

- same build failure found on hydra -- https://hydra.nixos.org/build/316208252/nixlog/1

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"  
- system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/hhyjq4dr4w4dwssm8vzq4cfjzxixhanp-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Mic92 @rski @SuperSandro2000 @zimbatm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473777
