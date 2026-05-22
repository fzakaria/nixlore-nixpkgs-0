From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] minimal-bootstrap: trim static outputs
Date: Fri, 22 May 2026 12:56:42 +0000
Message-ID: <522894.c4518832710@nixpkgs.nixlore.dev>
In-Reply-To: <522894@nixpkgs.nixlore.dev>
References: <522894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522894#issuecomment-4518832710
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking. I found the mismatch: my aggregate row was not actually the unique closure. I used `--recursive --closure-size` and summed the second column:

```sh
 nix path-info -rS $(nix build --no-link --print-out-paths --impure --expr 'let pkgs = import ./. { system = "x86_64-linux"; }; stage0 = import ./pkgs/stdenv/linux/stage0.nix{ localSystem = pkgs.stdenv.hostPlatform; inherit (pkgs) config lib; bootstrapFiles = null; }; in stage0.initialPath') | awk '{s += $2} END {printf "%.3f MiB\n", s / 1024 / 1024}'
 ```
That reproduces the PR body values for me: 694.942 MiB at 2fe5055395fe and 295.215 MiB at 0e0ec4db091a. But that double-counts shared dependencies, since -S is the closure size of each path in the recursive output. For the unique NAR-size closure, summing --recursive --size is the right metric:
```sh
nix path-info -rs $(nix build --no-link --print-out-paths --impure --expr 'let pkgs = import ./. { system = "x86_64-linux"; }; stage0 = import ./pkgs/stdenv/linux/stage0.nix{ localSystem = pkgs.stdenv.hostPlatform; inherit (pkgs) config lib; bootstrapFiles = null; }; in stage0.initialPath') | awk '{s += $2} END {printf "%.3f MiB\n", s / 1024 / 1024}'
 ```
That matches your numbers: 395.250 MiB -> 212.709 MiB, or -182.541 MiB (-46.2%). I’ll update the PR body to use that row instead.
