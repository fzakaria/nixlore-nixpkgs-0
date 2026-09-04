From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: execline (cross compiling)
Date: Fri, 04 Sep 2026 14:46:23 +0000
Message-ID: <559916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559916
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. nix-build  .../path/to/unstable-nixpkgs -A pkgsCross.aarch64-multiplatform.execline

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase                                                                                       15:40 [40/1923]
unpacking source archive /nix/store/idlnf8yn62sca86vwg60ih3wrcxzqakh-execline-2.9.9.2.tar.gz                                    
source root is execline-2.9.9.2                                                                                                 
setting SOURCE_DATE_EPOCH to timestamp 1784022929 of file "execline-2.9.9.2/README"                                             
Running phase: patchPhase                                                                                                       
Running phase: updateAutotoolsGnuConfigScriptsPhase                                                                             
Running phase: updateAutotoolsGnuConfigScriptsPhase                                                                             
Running phase: configurePhase                                                                                                   
patching script interpreter paths in ./configure                                                                                
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/9ipfvwnqp1q8ijnmi5sxvlx9r8w34lw3-bash-5.3p15/bin/sh" 
configure flags: --prefix=/nix/store/15zbkv7p29pnw1klqqd4f7yk40qxaj1q-execline-aarch64-unknown-linux-gnu-2.9.9.2 --bindir=/nix/s
tore/rinqy9ripdalydvmsr6jwinmaqx8w5vi-execline-aarch64-unknown-linux-gnu-2.9.9.2-bin/bin --sbindir=/nix/store/rinqy9ripdalydvmsr
6jwinmaqx8w5vi-execline-aarch64-unknown-linux-gnu-2.9.9.2-bin/sbin --includedir=/nix/store/l3029svij8k8g7r0fyzmz8pdkpnavy56-exec
line-aarch64-unknown-linux-gnu-2.9.9.2-dev/include --mandir=/nix/store/mi4a5yr81rnli68z9dgsyllxyhv6caig-execline-aarch64-unknown
-linux-gnu-2.9.9.2-man/share/man --infodir=/nix/store/rinqy9ripdalydvmsr6jwinmaqx8w5vi-execline-aarch64-unknown-linux-gnu-2.9.9.
2-bin/share/info --docdir=/nix/store/4gxd5g74c66cyzamf7pdi1kqlxfa8s9h-execline-aarch64-unknown-linux-gnu-2.9.9.2-doc/share/doc/e
xecline-aarch64-unknown-linux-gnu --libdir=/nix/store/jmhhq4ghdmq2sf5yynz36qjhwxjlp0dn-execline-aarch64-unknown-linux-gnu-2.9.9.
2-lib/lib --libexecdir=/nix/store/jmhhq4ghdmq2sf5yynz36qjhwxjlp0dn-execline-aarch64-unknown-linux-gnu-2.9.9.2-lib/libexec --loca
ledir=/nix/store/jmhhq4ghdmq2sf5yynz36qjhwxjlp0dn-execline-aarch64-unknown-linux-gnu-2.9.9.2-lib/share/locale --libdir=/nix/stor
e/jmhhq4ghdmq2sf5yynz36qjhwxjlp0dn-execline-aarch64-unknown-linux-gnu-2.9.9.2-lib/lib --dynlibdir=/nix/store/15zbkv7p29pnw1klqqd
4f7yk40qxaj1q-execline-aarch64-unknown-linux-gnu-2.9.9.2/lib --libexecdir=/nix/store/jmhhq4ghdmq2sf5yynz36qjhwxjlp0dn-execline-a
arch64-unknown-linux-gnu-2.9.9.2-lib/libexec --bindir=/nix/store/rinqy9ripdalydvmsr6jwinmaqx8w5vi-execline-aarch64-unknown-linux
-gnu-2.9.9.2-bin/bin --includedir=/nix/store/l3029svij8k8g7r0fyzmz8pdkpnavy56-execline-aarch64-unknown-linux-gnu-2.9.9.2-dev/inc
lude --pkgconfdir=/nix/store/l3029svij8k8g7r0fyzmz8pdkpnavy56-execline-aarch64-unknown-linux-gnu-2.9.9.2-dev/lib/pkgconfig --wit
h-sysdeps=/nix/store/abbpik83fy7x3if0n5j384hh57gh101v-skalibs-aarch64-unknown-linux-gnu-2.15.1.0-lib/lib/skalibs/sysdeps --enabl
e-absolute-paths --with-sysdep-devurandom=yes --enable-shared --with-pkgconfig=pkg-config --enable-pkgconfig --build=x86_64-unkn
own-linux-gnu --host=aarch64-unknown-linux-gnu                                                                                  
./configure: line 270: pkg-config: command not found                                                                            
./configure: fatal: pkg-config --atleast-version=2.15.1.0 --print-errors -- libskarnet failed                                   
error: Cannot build '/nix/store/22dj0z0innwpvigcamydkcpy50f20nkg-execline-aarch64-unknown-linux-gnu-2.9.9.2.drv'.
```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.05 (Yarara), 26.05.6603.5b4f72e1705a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(dan): `""`
 - channels(root): `"nixos-26.05, telent-nixos-config"`
 - nixpkgs: `/nix/store/zi6yl15nyy4jk8n4iirm36n76aknhr0r-nixos-26.05/nixos`

### Notify maintainers

@pmahoney @Profpatsch @alyssais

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
GitHub: https://github.com/NixOS/nixpkgs/issues/559916
