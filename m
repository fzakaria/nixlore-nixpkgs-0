From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.libcublas: use standalone cuBLAS releases
Date: Tue, 27 Oct 2026 03:10:10 +0000
Message-ID: <574103.r5661733103@nixpkgs.nixlore.dev>
In-Reply-To: <574103@nixpkgs.nixlore.dev>
References: <574103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574103#pullrequestreview-5661733103
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## on mainline

```bash
$ nix-instantiate --eval --expr '(builtins.head (import ./. { config.allowUnfree = true; }).cudaPackages.libcublas.meta.license).redistributable'
true

$ nix-build --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }' -A cudaPackages.libcublas.src
/nix/store/yff31sard66hl5pmj7zgs27skik75gvv-libcublas-13.8.2.12-source

$ cuobjdump --list-elf result/lib/libcublasLt.so.13.8.* | grep -o 'sm_[0-9]*' | sort -uV | tr '\n' ' '
sm_75 sm_80 sm_86 sm_89 sm_90 sm_100 sm_103 sm_110 sm_120 sm_121 
```

## on this PR branch

```bash
# regression
$ nix-instantiate --eval --expr '(builtins.head (import ./. { config.allowUnfree = true; }).cudaPackages.libcublas.meta.license).redistributable'
false

# good
$ nix-build --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }' -A cudaPackages.libcublas.src
/nix/store/ra649l0zgqhfa9f6lcdlrzs0b547ybpa-libcublas-13.8.0.4-source

# good
$ cuobjdump --list-elf result/lib/libcublasLt.so.13.8.* | grep -o 'sm_[0-9]*' | sort -uV | tr '\n' ' '
sm_75 sm_80 sm_86 sm_89 sm_90 sm_100 sm_103 sm_110 sm_120 sm_121
```
