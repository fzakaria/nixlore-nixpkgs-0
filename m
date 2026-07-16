From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: expand-response-params (on riscv64-linux)
Date: Thu, 16 Jul 2026 11:16:11 +0000
Message-ID: <519932.c4991184759@nixpkgs.nixlore.dev>
In-Reply-To: <519932@nixpkgs.nixlore.dev>
References: <519932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519932#issuecomment-4991184759
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Have try to reproduce your issue on my riscv64 builders :

**Information from builder :**
```
nix --version
nix (Nix) 2.34.7
```
```
uname -a
Linux build06 7.2.0-rc2 #1-NixOS SMP PREEMPT Tue Jan  1 00:00:00 UTC 1980 riscv64 GNU/Linux
```
**First test :**
```
nix-build '<nixpkgs>' -A stdenv.cc.expand-response-params
/nix/store/8fjx3gn57ccgql0s3zdngxxks15916i4-expand-response-params
```
**Specific commit test :** (80bd90efcad203e11e2c13e968c82a0ce2db3a2e)
Related to : https://github.com/Pandapip1/nixos-linux-rt/actions/runs/29132155909/job/86489400432
```
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/80bd90efcad203e11e2c13e968c82a0ce2db3a2e.tar.gz   '<nixpkgs>' -A stdenv.cc.expand-response-params
unpacking 'https://github.com/NixOS/nixpkgs/archive/80bd90efcad203e11e2c13e968c82a0ce2db3a2e.tar.gz' into the Git cache...
/nix/store/wbsmzygr3x3p1x80z7hxmql70k8jfhvf-expand-response-params
```
**Also have check :**
```
nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/80bd90efcad203e11e2c13e968c82a0ce2db3a2e.tar.gz \
  '<nixpkgs>' -A stdenv.cc.expand-response-params --option substitute false --check
checking outputs of '/nix/store/pydzn16dfdnzz1raycmqbi1hcls0cp6z-expand-response-params.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/wbsmzygr3x3p1x80z7hxmql70k8jfhvf-expand-response-params
shrinking /nix/store/wbsmzygr3x3p1x80z7hxmql70k8jfhvf-expand-response-params/bin/expand-response-params
checking for references to /build/ in /nix/store/wbsmzygr3x3p1x80z7hxmql70k8jfhvf-expand-response-params...
stripping (with command strip and flags -S -p) in  /nix/store/wbsmzygr3x3p1x80z7hxmql70k8jfhvf-expand-response-params/bin
/nix/store/wbsmzygr3x3p1x80z7hxmql70k8jfhvf-expand-response-params
```
**Test on x86_64 builder :**
```
nix-build '<nixpkgs>' -A stdenv.cc.expand-response-params --system riscv64-linux
/nix/store/8fjx3gn57ccgql0s3zdngxxks15916i4-expand-response-params
```
```
nix-build '<nixpkgs>' -A stdenv.cc.expand-response-params --system riscv64-linux --option substitute false --check
checking outputs of '/nix/store/8ppja82ddll2rmig34fmi7bgmpmds8lh-expand-response-params.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/8fjx3gn57ccgql0s3zdngxxks15916i4-expand-response-params
shrinking /nix/store/8fjx3gn57ccgql0s3zdngxxks15916i4-expand-response-params/bin/expand-response-params
checking for references to /build/ in /nix/store/8fjx3gn57ccgql0s3zdngxxks15916i4-expand-response-params...
stripping (with command strip and flags -S -p) in  /nix/store/8fjx3gn57ccgql0s3zdngxxks15916i4-expand-response-params/bin
/nix/store/8fjx3gn57ccgql0s3zdngxxks15916i4-expand-response-params
```
Best Regards
