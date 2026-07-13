From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.attrsets.mergeAttrsList: simplify
Date: Mon, 13 Jul 2026 03:24:04 +0000
Message-ID: <541292.c4954141771@nixpkgs.nixlore.dev>
In-Reply-To: <541292@nixpkgs.nixlore.dev>
References: <541292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541292#issuecomment-4954141771
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran another benchmark where there are actually duplicate keys:
```nix
data = genList (
  n:
  listToAttrs (
    genList (
      m:
      let
        # Integer divide n by two to create duplicate attributes
        key = "halfn${toString (n / 2)}m${toString m}";
        val = "n${toString n}m${toString m}";
      in
      nameValuePair key val
    ) 100
  )
) 10000;
```
(taken from the test) and `mergeAttrsList` as introduced by https://github.com/NixOS/nixpkgs/pull/528677 comes out ahead this time:
```
Benchmark 1: nix-instantiate --eval --strict ./benchmark.nix -A a
  Time (mean ± σ):     21.668 s ±  8.928 s    [User: 72.309 s, System: 0.500 s]
  Range (min … max):   17.569 s … 44.939 s    10 runs
 
Benchmark 2: nix-instantiate --eval --strict ./benchmark.nix -A b
  Time (mean ± σ):      1.560 s ±  0.019 s    [User: 1.650 s, System: 0.132 s]
  Range (min … max):    1.528 s …  1.584 s    10 runs
 
Benchmark 3: nix-instantiate --eval --strict ./benchmark.nix -A c
  Time (mean ± σ):      2.067 s ±  0.020 s    [User: 2.219 s, System: 0.148 s]
  Range (min … max):    2.047 s …  2.118 s    10 runs
 
Benchmark 4: nix-instantiate --eval --strict ./benchmark.nix -A d
  Time (mean ± σ):      1.852 s ±  0.008 s    [User: 1.832 s, System: 0.147 s]
  Range (min … max):    1.840 s …  1.868 s    10 runs
 
Summary
  nix-instantiate --eval --strict ./benchmark.nix -A b ran
    1.19 ± 0.02 times faster than nix-instantiate --eval --strict ./benchmark.nix -A d
    1.32 ± 0.02 times faster than nix-instantiate --eval --strict ./benchmark.nix -A c
   13.89 ± 5.73 times faster than nix-instantiate --eval --strict ./benchmark.nix -A a
```
