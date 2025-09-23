From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.openssh ( libredirect is not available on static builds.)
Date: Tue, 23 Sep 2025 14:16:53 +0000
Message-ID: <445548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445548
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce


$ nix-build -A pkgsStatic.openssh

triggers a ` libredirect is not available on static builds.` .

I am a bit surprised since it seems to be accounted for in pkgs/tools/networking/openssh/common.nix: 
```
      ${lib.optionalString (
        !stdenv.buildPlatform.isStatic
      ) "LD_PRELOAD=${libredirect}/lib/libredirect.so"}
```

I tried to remove those lines as a quickfix but was then greeted with 

```
    error: Package ‘linux-pam-1.7.1’ in /nix/store/96wmpqsg25234a8183sgqraylsrz89vh-source/pkgs/by-name/li/linux-pam/package.nix:137 is not available on the requested hostPlatform:
         hostPlatform.system = "x86_64-linux"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [
           {
             isStatic = true;
             parsed = { };
           }
         ]
       , refusing to evaluate.

``` 

and gave up.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

I was not able to find the associate job on hydra.

### Relevant log output

```console
183|         result

       … from call site
         at /nix/store/0q7dci6lm4vi96pa37310xnqhfc8wlnw-source/lib/customisation.nix:163:18:
          162|       let
          163|         result = f origArgs;
             |                  ^
          164|

       … while calling anonymous lambda
         at /nix/store/0q7dci6lm4vi96pa37310xnqhfc8wlnw-source/pkgs/by-name/li/libredirect/package.nix:1:1:
            1| {
             | ^
            2|   lib,

       … while calling the 'throw' builtin
         at /nix/store/0q7dci6lm4vi96pa37310xnqhfc8wlnw-source/pkgs/by-name/li/libredirect/package.nix:10:3:
            9| if stdenv.hostPlatform.isStatic then
           10|   throw ''
             |   ^
           11|     libredirect is not available on static builds.

       error: libredirect is not available on static builds.

       Please fix your derivation to not depend on libredirect on static
       builds, using something like following:

         nativeBuildInputs =
           lib.optional (!stdenv.buildPlatform.isStatic) libredirect;

       and disable tests as necessary, although fixing tests to work without
       libredirect is even better.

       libredirect uses LD_PRELOAD feature of dynamic loader and does not
       work on static builds where dynamic loader is not used.
```

### Additional context

_No response_

### System metadata

nixos-unstable

### Notify maintainers


I couldnt find maintainers in pkgs/tools/networking/openssh/common.nix but the repl gave me: 

```
> lib.debug.traceVal pkgsStatic.openssh.meta.maintainers    
trace: [ { email = "philip.taron@gmail.com"; github = "philiptaron"; githubId = 43863; name = "Philip Taron"; } { email = "me+nixpkgs@numin.it"; github = "numinit"; githubId = 369111; keys = [ { fingerprint = "FD28 F9C9 81C5 D78E 56E8  8311 5C3E B94D 198F 1491"; } { fingerprint = "C48F 475F 30A9 B192 3213  D5D5 C6E2 4809 77B2 F2F4"; } { fingerprint = "190B DA97 F616 DE35 6899  ED17 F819 F1AF 2FC1 C1FF"; } ]; name = "Morgan Jones"; } { email = "janne@hess.ooo"; github = "dasJ"; githubId = 4971975; matrix = "@janne.hess:helsinki-systems.de"; name = "Janne Heß"; } { email = "simon-hauser@outlook.com"; github = "Conni2461"; githubId = 15233006; name = "Simon Hauser"; } { email = "joachim.ernst@helsinki-systems.de"; github = "helsinki-Jo"; githubId = 155722885; name = "Joachim Ernst"; } ]
```

so 

@philiptaron 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/445548
