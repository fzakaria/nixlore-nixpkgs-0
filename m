From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luaPackages.buildLuarocksPackage: failure to test
Date: Sat, 04 Oct 2025 04:34:23 +0000
Message-ID: <448437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448437
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

https://github.com/NixOS/nixpkgs/blob/955dacef9de29cbb7883fec19567a181869779ab/pkgs/development/interpreters/lua-5/build-luarocks-package.nix#L210-L234

Did y'all know checkPhase runs before installPhase, and thus when you try to run your checks, theres no package to test yet?

### Steps to reproduce

luarocks tests run before build does.

Try adding doCheck = true to a package like this which requires a build step rather than being all pure lua

https://github.com/BirdeeHub/tomlua/blob/f5b24096da63c5cc4dc2084cb4009080e708fa96/flake.nix#L23-L29

It won't find the package in the check phase

(I found this out looking to polish off the linked project and submit it here and make an announcement. When I tried to make the luarocks tests run, I ran into this issue.)

### Expected behaviour

build the package in the build phase, or test the package in some later phase

### Screenshots

_No response_

### Relevant log output

```console
       > structuredAttrs is enabled
       > Sourcing luarocks-check-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/84i9xvdv7j3mnpzaar2ym10bf3rn0lfv-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Running phase: checkPhase
       >
       > tomlua scm-1 depends on lua >= 5.1 (5.1-1 provided by VM: success)
       >
       >
       > Error: /build/source/lib/tomlua.so not built. Run make build first.
       > make: *** [Makefile:42: test] Error 1
```

Notice how the print says buildPhase and then immediately it says checkPhase?
Well, buildPhase is not used to build the package. installPhase is.

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.20250718.8131c0e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/a9r2ysn288mv741rhfw6n407fpvwwkg9-vy61lbm4za6dbgck79zz539zgxy747gr-source`

### Notify maintainers

@teto 
@khaneliman 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448437
