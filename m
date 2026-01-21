From: "JyJyJcr" <JyJyJcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc: incorrect ABI on aarch64-darwin
Date: Wed, 21 Jan 2026 14:30:10 +0000
Message-ID: <481285.c3778432956@nixpkgs.nixlore.dev>
In-Reply-To: <481285@nixpkgs.nixlore.dev>
References: <481285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481285#issuecomment-3778432956
X-GitHub-Login: JyJyJcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue appears to stem from the simplistic handling of the `--build`, `--host`, and `--target` flags. Currently we pass
`stdenv.{host,build,target}Platform.config` to these options, respectively. On the `aarch64-darwin` platform, this resolves to `arm64-apple-darwin`. (see https://github.com/NixOS/nixpkgs/issues/401364)

However, this value is not a valid GCC configure triple:
1. ~~GCC expects `aarch64` as the CPU type, but we provide `arm64`.~~ CPU type `arm64` is canonicalized to `aarch64` internally, at `config.sub`.
2. GCC expects `darwin<version>` for the system type, but we provide just `darwin`.

The test failure is triggered by this section of Iains’ patch:
https://github.com/iains/gcc-14-branch/blob/820e9ea4fddd1d70ced172f97e4ef975d077475e/gcc/config.gcc#L1180-L1198
It enables `STACK_USE_CUMULATIVE_ARGS_INIT`, which in turn enables `-fstack-use-cumulative-args` by default. However, because the logic matches only targets of the form `aarch64*-*-darwin2*`, our target triple `arm64-apple-darwin`, though canonicalized into `aarch64-apple-darwin`, skip this configuration.

If we forcibly replace the `--build`,`--host`,and `--target` flags with `aarch64-apple-darwin20` (using a dummy Darwin version), the issue is resolved.

Reproducer (note: this builds a patched GCC):
```
nix build 'github:JyJyJcr/nix-gcc-aarch64-darwin-test?rev=ede6060979f958e5d90eb8d25165a2d6c07c91b1#checks.aarch64-darwin.stackTest-patched'
```
