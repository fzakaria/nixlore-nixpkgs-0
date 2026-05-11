From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: pass result of lib.systems.equals around rather than recomputing
Date: Mon, 11 May 2026 15:26:32 +0000
Message-ID: <516034.r4264989205@nixpkgs.nixlore.dev>
In-Reply-To: <516034@nixpkgs.nixlore.dev>
References: <516034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516034#pullrequestreview-4264989205
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As with most conditions on cross, these are kind of evil. But I’m happy to get a perf improvement.

```
shion:~/Developer/nixpkgs  (empty) (no description set)
❭ nix eval -f . pkgsCross.gnu64.stdenv.cc
«derivation /nix/store/8cc4wngkkcfsxjnrf83ab6401l7ph0xm-x86_64-unknown-linux-gnu-gcc-wrapper-15.2.0.drv»

shion:~/Developer/nixpkgs  (empty) (no description set)
❭ nix eval -f ../nixpkgs-before pkgsCross.gnu64.stdenv.cc
«derivation /nix/store/8cc4wngkkcfsxjnrf83ab6401l7ph0xm-x86_64-unknown-linux-gnu-gcc-wrapper-15.2.0.drv»

shion:~/Developer/nixpkgs  (empty) (no description set)
❭ hyperfine --warmup 5 'nix eval -f ../nixpkgs-before pkgsCross.gnu64.pandoc' 'nix eval -f . pkgsCross.gnu64.pandoc'
Benchmark 1: nix eval -f ../nixpkgs-before pkgsCross.gnu64.pandoc
  Time (mean ± σ):     830.7 ms ±   4.8 ms    [User: 553.2 ms, System: 90.5 ms]
  Range (min … max):   824.2 ms … 838.2 ms    10 runs
 
Benchmark 2: nix eval -f . pkgsCross.gnu64.pandoc
  Time (mean ± σ):     830.6 ms ±   4.7 ms    [User: 554.1 ms, System: 89.8 ms]
  Range (min … max):   821.5 ms … 838.7 ms    10 runs
 
Summary
  nix eval -f . pkgsCross.gnu64.pandoc ran
    1.00 ± 0.01 times faster than nix eval -f ../nixpkgs-before pkgsCross.gnu64.pandoc

shion:~/Developer/nixpkgs  (empty) (no description set)
❭ hyperfine --warmup 5 'nix eval --eval-system aarch64-linux -f ../nixpkgs-before firefox' 'nix eval --eval-system aarch64-linux -f . firefox'
Benchmark 1: nix eval --eval-system aarch64-linux -f ../nixpkgs-before firefox
  Time (mean ± σ):      1.166 s ±  0.060 s    [User: 0.701 s, System: 0.127 s]
  Range (min … max):    1.103 s …  1.298 s    10 runs
 
Benchmark 2: nix eval --eval-system aarch64-linux -f . firefox
  Time (mean ± σ):      1.103 s ±  0.020 s    [User: 0.695 s, System: 0.120 s]
  Range (min … max):    1.072 s …  1.128 s    10 runs
 
Summary
  nix eval --eval-system aarch64-linux -f . firefox ran
    1.06 ± 0.06 times faster than nix eval --eval-system aarch64-linux -f ../nixpkgs-before firefox

shion:~/Developer/nixpkgs  (empty) (no description set)
❭ hyperfine --warmup 5 'nix eval --eval-system aarch64-linux -f ../nixpkgs-before pkgsCross.gnu64.firefox' 'nix eval --eval-system aarch64-linux -f . pkgsCross.gnu64.firefox'
Benchmark 1: nix eval --eval-system aarch64-linux -f ../nixpkgs-before pkgsCross.gnu64.firefox
  Time (mean ± σ):      2.185 s ±  0.034 s    [User: 1.656 s, System: 0.203 s]
  Range (min … max):    2.120 s …  2.226 s    10 runs
 
Benchmark 2: nix eval --eval-system aarch64-linux -f . pkgsCross.gnu64.firefox
  Time (mean ± σ):      2.131 s ±  0.030 s    [User: 1.643 s, System: 0.199 s]
  Range (min … max):    2.074 s …  2.175 s    10 runs
 
Summary
  nix eval --eval-system aarch64-linux -f . pkgsCross.gnu64.firefox ran
    1.03 ± 0.02 times faster than nix eval --eval-system aarch64-linux -f ../nixpkgs-before pkgsCross.gnu64.firefox
```
