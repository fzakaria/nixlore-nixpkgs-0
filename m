From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cunico: migrate src to codeberg
Date: Tue, 23 Dec 2025 03:18:56 +0000
Message-ID: <472270.c3684929495@nixpkgs.nixlore.dev>
In-Reply-To: <472270@nixpkgs.nixlore.dev>
References: <472270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472270#issuecomment-3684929495
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #472270
- Attribute: `cunicu`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).cunicu.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/3yqxa8ncbzdy4dx56vnmpxhk0nkcbdcv-source.drv
building '/nix/store/3yqxa8ncbzdy4dx56vnmpxhk0nkcbdcv-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://codeberg.org/cunicu/cunicu/archive/v0.12.0.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100  1083k 100  1083k   0     0 352609     0   0:00:03  0:00:03 --:--:-- 352545
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).cunicu'`
- **Status**: Exit Code: 0

Package Build Logs
```
copying path '/nix/store/a10a44rm69mvdwxqla0xfklsrq07q05j-protoc-gen-go-1.36.11' from 'https://cache.nixos.org'...
checking outputs of '/nix/store/i7lsp90yvmmk7inlj2dhy9spa4y4yp6s-cunicu-0.12.0.drv'...
cunicu> Using versionCheckHook
cunicu> Running phase: unpackPhase
cunicu> unpacking source archive /nix/store/wavr27855rfrpp10nvl9hy0kfn4q0x5w-source
cunicu> source root is source
cunicu> Running phase: patchPhase
cunicu> Running phase: updateAutotoolsGnuConfigScriptsPhase
cunicu> Running phase: configurePhase
cunicu> Running phase: buildPhase
cunicu> Building subPackage ./cmd/cunicu
cunicu> Building subPackage ./pkg/backoff
cunicu> Building subPackage ./pkg/buildinfo
cunicu> Building subPackage ./pkg/crypto
cunicu> Building subPackage ./pkg/crypto/siphash
cunicu> Building subPackage ./pkg/daemon
cunicu> Building subPackage ./pkg/daemon/feature/autocfg
cunicu> Building subPackage ./pkg/daemon/feature/cfgsync
cunicu> Building subPackage ./pkg/daemon/feature/epdisc
cunicu> Building subPackage ./pkg/daemon/feature/hooks
cunicu> Building subPackage ./pkg/daemon/feature/hsync
cunicu> Building subPackage ./pkg/daemon/feature/pdisc
cunicu> Building subPackage ./pkg/daemon/feature/rtsync
cunicu> Building subPackage ./pkg/device
cunicu> Building subPackage ./pkg/ice
cunicu> Building subPackage ./pkg/link
cunicu> Building subPackage ./pkg/log
cunicu> Building subPackage ./pkg/net
cunicu> Building subPackage ./pkg/os
cunicu> Building subPackage ./pkg/os/systemd
cunicu> Building subPackage ./pkg/proto
cunicu> Building subPackage ./pkg/proto/core
cunicu> Building subPackage ./pkg/proto/feature/epdisc
cunicu> Building subPackage ./pkg/proto/feature/hooks
cunicu> Building subPackage ./pkg/proto/feature/pdisc
cunicu> Building subPackage ./pkg/proto/feature/pske
cunicu> Building subPackage ./pkg/proto/rpc
cunicu> Building subPackage ./pkg/proto/signaling
cunicu> Building subPackage ./pkg/rpc
cunicu> Building subPackage ./pkg/signaling
cunicu> Building subPackage ./pkg/signaling/grpc
cunicu> Building subPackage ./pkg/signaling/inprocess
cunicu> Building subPackage ./pkg/types
cunicu> Building subPackage ./pkg/types/maps
cunicu> Building subPackage ./pkg/types/slices
cunicu> Building subPackage ./pkg/wg
cunicu> Building subPackage ./pkg/wg/tracer
cunicu> package cunicu.li/cunicu/pkg/wg/tracer: build constraints exclude all Go files in /build/source/pkg/wg/tracer
cunicu> Building subPackage ./pkg/wg/tracer/kernel
cunicu> Building subPackage ./test
cunicu> Building subPackage ./test/e2e
cunicu> cunicu.li/cunicu/test/e2e: build constraints exclude all Go files in /build/source/test/e2e
cunicu> Building subPackage ./test/e2e/nodes
cunicu> Building subPackage ./test/e2e/nodes/options
cunicu> Building subPackage ./test/e2e/nodes/options/wg
cunicu> Building subPackage ./test/systemd
cunicu> package cunicu.li/cunicu/test/systemd: build constraints exclude all Go files in /build/source/test/systemd
cunicu> Running phase: checkPhase
cunicu> ?       cunicu.li/cunicu/cmd/cunicu     [no test files]
cunicu> ok      cunicu.li/cunicu/pkg/backoff    0.006s
cunicu> ok      cunicu.li/cunicu/pkg/crypto     0.234s
cunicu> ok      cunicu.li/cunicu/pkg/crypto/siphash     0.007s
cunicu> ok      cunicu.li/cunicu/pkg/daemon     0.008s
cunicu> ok      cunicu.li/cunicu/pkg/device     0.006s
cunicu> ok      cunicu.li/cunicu/pkg/ice        0.007s
cunicu> ok      cunicu.li/cunicu/pkg/link       0.009s
cunicu> ok      cunicu.li/cunicu/pkg/log        0.041s
cunicu> ok      cunicu.li/cunicu/pkg/net        2.341s
cunicu> ok      cunicu.li/cunicu/pkg/os 0.014s
cunicu> ok      cunicu.li/cunicu/pkg/os/systemd 1.248s
cunicu> ok      cunicu.li/cunicu/pkg/proto      0.006s
cunicu> ok      cunicu.li/cunicu/pkg/proto/signaling    0.007s
cunicu> ok      cunicu.li/cunicu/pkg/rpc        0.006s
cunicu> ok      cunicu.li/cunicu/pkg/signaling  0.006s
cunicu> ok      cunicu.li/cunicu/pkg/signaling/grpc     0.104s
cunicu> ok      cunicu.li/cunicu/pkg/signaling/inprocess        0.072s
cunicu> ok      cunicu.li/cunicu/pkg/types      0.007s
cunicu> ok      cunicu.li/cunicu/pkg/types/slices       0.008s
cunicu> ok      cunicu.li/cunicu/pkg/wg 0.008s
cunicu> ok      cunicu.li/cunicu/test   0.006s
cunicu> ok      cunicu.li/cunicu/test/e2e       0.011s
cunicu> Running phase: installPhase
cunicu> Running phase: fixupPhase
cunicu> shrinking RPATHs of ELF executables and libraries in /nix/store/nmlamjsyw8z5ff9m3ydaq4hh1lq59b47-cunicu-0.12.0
cunicu> shrinking /nix/store/nmlamjsyw8z5ff9m3ydaq4hh1lq59b47-cunicu-0.12.0/bin/cunicu
cunicu> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
cunicu> checking for references to /build/ in /nix/store/nmlamjsyw8z5ff9m3ydaq4hh1lq59b47-cunicu-0.12.0...
cunicu> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
cunicu> gzipping man pages under /nix/store/nmlamjsyw8z5ff9m3ydaq4hh1lq59b47-cunicu-0.12.0/share/man/
cunicu> patching script interpreter paths in /nix/store/nmlamjsyw8z5ff9m3ydaq4hh1lq59b47-cunicu-0.12.0
cunicu> stripping (with command strip and flags -S -p) in  /nix/store/nmlamjsyw8z5ff9m3ydaq4hh1lq59b47-cunicu-0.12.0/bin
cunicu> Running phase: installCheckPhase
cunicu> Executing versionCheckPhase
cunicu> Successfully managed to find version 0.12.0 in the output of the command /nix/store/nmlamjsyw8z5ff9m3ydaq4hh1lq59b47-cunicu-0.12.0/bin/cunicu version
cunicu> client: 0.12.0 (os=linux, arch=amd64, built-by=Nix)
cunicu> Finished versionCheckPhase
cunicu> no Makefile or custom installCheckPhase, doing nothing

```
