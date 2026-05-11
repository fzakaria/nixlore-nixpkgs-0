From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.equals: only filter functions once
Date: Mon, 11 May 2026 16:16:08 +0000
Message-ID: <513844.r4265389049@nixpkgs.nixlore.dev>
In-Reply-To: <513844@nixpkgs.nixlore.dev>
References: <513844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513844#pullrequestreview-4265389049
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good:

```
shion:~/Developer/nixpkgs  (empty) (no description set)
❭ hyperfine --warmup 5 'nix eval --eval-system aarch64-linux -f ../nixpkgs-before pkgsCross.gnu64.firefox' 'nix eval --eval-system aarch64-linux -f . pkgsCross.gnu64.firefox'
Benchmark 1: nix eval --eval-system aarch64-linux -f ../nixpkgs-before pkgsCross.gnu64.firefox
  Time (mean ± σ):      1.999 s ±  0.034 s    [User: 1.621 s, System: 0.193 s]
  Range (min … max):    1.956 s …  2.081 s    10 runs
 
Benchmark 2: nix eval --eval-system aarch64-linux -f . pkgsCross.gnu64.firefox
  Time (mean ± σ):      1.969 s ±  0.025 s    [User: 1.615 s, System: 0.192 s]
  Range (min … max):    1.930 s …  1.994 s    10 runs
 
Summary
  nix eval --eval-system aarch64-linux -f . pkgsCross.gnu64.firefox ran
    1.02 ± 0.02 times faster than nix eval --eval-system aarch64-linux -f ../nixpkgs-before pkgsCross.gnu64.firefox
```

I also tested it against a version without `_withoutFunctions` using `equals = a: b: removeAttrs a functionNames == removeAttrs b functionNames;` (i.e. an improved version of https://github.com/NixOS/nixpkgs/pull/507394):

```
shion:~/Developer/nixpkgs  (empty) (no description set)
❭ hyperfine --warmup 5 'nix eval --eval-system aarch64-linux -f ../nixpkgs-before pkgsCross.gnu64.firefox' 'nix eval --eval-system aarch64-linux -f . pkgsCross.gnu64.firefox'
Benchmark 1: nix eval --eval-system aarch64-linux -f ../nixpkgs-before pkgsCross.gnu64.firefox
  Time (mean ± σ):      2.016 s ±  0.034 s    [User: 1.627 s, System: 0.199 s]
  Range (min … max):    1.968 s …  2.072 s    10 runs
 
Benchmark 2: nix eval --eval-system aarch64-linux -f . pkgsCross.gnu64.firefox
  Time (mean ± σ):      2.004 s ±  0.071 s    [User: 1.628 s, System: 0.200 s]
  Range (min … max):    1.928 s …  2.176 s    10 runs
 
Summary
  nix eval --eval-system aarch64-linux -f . pkgsCross.gnu64.firefox ran
    1.01 ± 0.04 times faster than nix eval --eval-system aarch64-linux -f ../nixpkgs-before pkgsCross.gnu64.firefox
```

Seems like this version wins, although of course as always it’s too noisy to really tell.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
