From: "gerwin3" <gerwin3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: nsys-ui: No such file or directory
Date: Tue, 28 Oct 2025 15:10:16 +0000
Message-ID: <445783.c3456987380@nixpkgs.nixlore.dev>
In-Reply-To: <445783@nixpkgs.nixlore.dev>
References: <445783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445783#issuecomment-3456987380
X-GitHub-Login: gerwin3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into it!

I ran:

```bash
nix shell --impure --expr 'with builtins; with import (getFlake github:NixOS/nixpkgs/f71cd02b7585bee611b1b57d4cce32d4f6238c66) { config = { allowUnfree = true; cudaSupport = true; }; }; cudaPackages.nsight_systems' --command 'nsys-ui'
```

And unfortunately still get:

```
error: unable to execute 'nsys-ui': No such file or directory
```

I also tried:

```bash
NIXPKGS_ALLOW_UNFREE=1 nix shell --impure "github:NixOS/nixpkgs/f71cd02b7585bee611b1b57d4cce32d4f6238c66#cudaPackages.nsight_systems"
```

But it complains that nsight_systems is broken:

```
error: Package ‘cuda12.8-nsight_systems-2024.6.2.225’ in /nix/store/gbb4bzgxpb3vvgkr9np4mzcvnh59plql-source/pkgs/development/cuda-modules/packages/nsight_systems.nix:166 is marked as broken, refusing to evaluate.
```
