From: "stdefeber" <stdefeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ghdl-gcc
Date: Wed, 01 Oct 2025 07:12:42 +0000
Message-ID: <447662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447662
X-GitHub-Login: stdefeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

- Installed Nix using the recommended multi-user installation.

$ sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon

- Created a project directory and traversed into it.

mkdir -p test_prj; cd test_prj

- Created a flake.nix

- Ran

$ nix flake update

- Ran

$ nix develop

[flake.txt](https://github.com/user-attachments/files/22632548/flake.txt)

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
I have only included the build error displayed in the terminal and parts of the build log, cause the full build log is to long.

Build Error:

error: Cannot build '/nix/store/s37acpk0lgr5211qq874sczr3s8j2gdm-ghdl-gcc-5.0.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/wy1ym9rf7cnsj9cczxgskc4qkil3xmwb-ghdl-gcc-5.0.1
       Last 25 log lines:
       > checking dynamic linker characteristics... (cached) GNU/Linux ld.so
       > checking how to hardcode library paths into programs... immediate
       > checking for CET support... yes
       > checking whether basename is declared... yes
       > checking whether gcc supports -W... yes
       > checking whether gcc supports -Wall... yes
       > checking for socket libraries... checking for connect... yes
       > checking for gethostbyname... yes
       >
       > checking for exported symbols... yes
       > checking for -rdynamic... yes
       > checking for library containing dlopen... none required
       > checking for -fPIC -shared... yes
       > checking for socketpair... yes
       > checking for select... yes
       > checking for fork... yes
       > configure: updating cache ./config.cache
       > checking that generated files are newer than configure... done
       > configure: creating ./config.status
       > config.status: creating Makefile
       > config.status: creating cc1plugin-config.h
       > config.status: executing depfiles commands
       > config.status: executing libtool commands
       > make[1]: Leaving directory '/build/source/gcc-objs'
       > make: *** [Makefile:1041: all] Error 2
       For full logs, run:
         nix log /nix/store/s37acpk0lgr5211qq874sczr3s8j2gdm-ghdl-gcc-5.0.1.drv
error: Cannot build '/nix/store/mh18qr5i3jyrnk0kysw1mid7jaxcx9z2-nix-shell-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k56kh6pyicf4nq72h1siskdjpn0bkrn8-nix-shell-env


Partial build log:

TARGET_CPU_DEFAULT="" \
HEADERS="auto-host.h ansidecl.h" DEFINES="" \
/nix/store/cfqbabpc7xwg8akbcchqbq3cai6qq2vs-bash-5.2p37/bin/bash ../../gcc-14.3.0/gcc/mkconfig.sh bconfig.h
make[2]: *** No rule to make target '../../gcc-14.3.0/gcc/vhdl/lang.opt.urls', needed by 's-options'.  Stop.
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/source/gcc-objs/gcc'
make[1]: *** [Makefile:4675: all-gcc] Error 2
make[1]: *** Waiting for unfinished jobs....
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-32-generic, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/35fckl1h7603c2b9y00dj0sb9fkaw94q-nixpkgs/nixpkgs`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/447662
