From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsvm: 3.33 -> 333
Date: Tue, 23 Dec 2025 02:18:45 +0000
Message-ID: <473004.c3684804014@nixpkgs.nixlore.dev>
In-Reply-To: <473004@nixpkgs.nixlore.dev>
References: <473004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473004#issuecomment-3684804014
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473004
- Attribute: `libsvm`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).libsvm.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/1aiwz8n21778hyqhcc7946m6g9iac49w-source.drv
building '/nix/store/1aiwz8n21778hyqhcc7946m6g9iac49w-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/cjlin1/libsvm/archive/refs/tags/v333.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 942549   0 942549   0     0  1426k     0  --:--:-- --:--:-- --:--:--  1426k
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).libsvm'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/3q78804bx9f7sysb11lz0d34lln06vpy-libsvm-333.drv'...
libsvm> Running phase: unpackPhase
libsvm> unpacking source archive /nix/store/n4kk2fdbnwfaibh0l8jnn2bxb6wgnfzg-source
libsvm> source root is source
libsvm> Running phase: patchPhase
libsvm> applying patch /nix/store/5g5yqq4bh6ync9zv1635v7hdaz5vg7jw-openmp.patch
libsvm> patching file Makefile
libsvm> Running phase: updateAutotoolsGnuConfigScriptsPhase
libsvm> Running phase: configurePhase
libsvm> no configure script, doing nothing
libsvm> Running phase: buildPhase
libsvm> build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash lib all
libsvm> g++ -Wall -Wconversion -O3 -fPIC -fopenmp -c svm.cpp
libsvm> g++ -shared -Wl,-soname,libsvm.so.3 -fopenmp svm.o -o libsvm.so.3
libsvm> g++ -Wall -Wconversion -O3 -fPIC -fopenmp svm-train.c svm.o -o svm-train -lm
libsvm> g++ -Wall -Wconversion -O3 -fPIC -fopenmp svm-predict.c svm.o -o svm-predict -lm
libsvm> g++ -Wall -Wconversion -O3 -fPIC -fopenmp svm-scale.c -o svm-scale
libsvm> Running phase: installPhase
libsvm> Running phase: fixupPhase
libsvm> shrinking RPATHs of ELF executables and libraries in /nix/store/h0p6bs5dw31s4xq473j16n0a0m870qax-libsvm-333
libsvm> shrinking /nix/store/h0p6bs5dw31s4xq473j16n0a0m870qax-libsvm-333/lib/libsvm.so.3
libsvm> checking for references to /build/ in /nix/store/h0p6bs5dw31s4xq473j16n0a0m870qax-libsvm-333...
libsvm> patching script interpreter paths in /nix/store/h0p6bs5dw31s4xq473j16n0a0m870qax-libsvm-333
libsvm> stripping (with command strip and flags -S -p) in  /nix/store/h0p6bs5dw31s4xq473j16n0a0m870qax-libsvm-333/lib
libsvm> shrinking RPATHs of ELF executables and libraries in /nix/store/d4rq68n2ln2d301njbws11k0xj62wadd-libsvm-333-bin
libsvm> shrinking /nix/store/d4rq68n2ln2d301njbws11k0xj62wadd-libsvm-333-bin/bin/svm-scale
libsvm> shrinking /nix/store/d4rq68n2ln2d301njbws11k0xj62wadd-libsvm-333-bin/bin/svm-train
libsvm> shrinking /nix/store/d4rq68n2ln2d301njbws11k0xj62wadd-libsvm-333-bin/bin/svm-predict
libsvm> checking for references to /build/ in /nix/store/d4rq68n2ln2d301njbws11k0xj62wadd-libsvm-333-bin...
libsvm> patching script interpreter paths in /nix/store/d4rq68n2ln2d301njbws11k0xj62wadd-libsvm-333-bin
libsvm> stripping (with command strip and flags -S -p) in  /nix/store/d4rq68n2ln2d301njbws11k0xj62wadd-libsvm-333-bin/bin
libsvm> shrinking RPATHs of ELF executables and libraries in /nix/store/wxnmfpgqqncq6bv69flxw96h26ngzzd1-libsvm-333-dev
libsvm> checking for references to /build/ in /nix/store/wxnmfpgqqncq6bv69flxw96h26ngzzd1-libsvm-333-dev...
libsvm> patching script interpreter paths in /nix/store/wxnmfpgqqncq6bv69flxw96h26ngzzd1-libsvm-333-dev
libsvm> rewriting symlink /nix/store/h0p6bs5dw31s4xq473j16n0a0m870qax-libsvm-333/lib/libsvm.so to be relative to /nix/store/h0p6bs5dw31s4xq473j16n0a0m870qax-libsvm-333
libsvm> rewriting symlink /nix/store/wxnmfpgqqncq6bv69flxw96h26ngzzd1-libsvm-333-dev/include/libsvm/svm.h to be relative to /nix/store/wxnmfpgqqncq6bv69flxw96h26ngzzd1-libsvm-333-dev

```
