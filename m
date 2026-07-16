From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.attrsets.mergeAttrsList: simplify
Date: Thu, 16 Jul 2026 02:30:27 +0000
Message-ID: <541292.c4987572764@nixpkgs.nixlore.dev>
In-Reply-To: <541292@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292#issuecomment-4987572764
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the benchmarks I see for by-name without this change:
```
Benchmark 1: nix eval --expr 'import ./pkgs/top-level/by-name-overlay.nix ./pkgs/by-name' --impure
  Time (mean ± σ):      26.6 ms ±   1.4 ms    [User: 16.1 ms, System: 10.7 ms]
  Range (min … max):    24.6 ms …  31.5 ms    95 runs
```
and with this change:
```
Benchmark 1: nix eval --expr 'import ./pkgs/top-level/by-name-overlay.nix ./pkgs/by-name' --impure
  Time (mean ± σ):      26.1 ms ±   1.3 ms    [User: 16.3 ms, System: 10.0 ms]
  Range (min … max):    24.3 ms …  30.8 ms    94 runs
```
