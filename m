From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 19:06:53 +0000
Message-ID: <513858.r4258356470@nixpkgs.nixlore.dev>
In-Reply-To: <513858@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#pullrequestreview-4258356470
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good!

```
shion:~/Developer/nixpkgs  (empty) (no description set)
❭ hyperfine --warmup 2 'nix eval -f ../nixpkgs-before hello' 'nix eval -f . hello'
Benchmark 1: nix eval -f ../nixpkgs-before hello
  Time (mean ± σ):     372.2 ms ±  11.6 ms    [User: 197.4 ms, System: 55.4 ms]
  Range (min … max):   363.3 ms … 403.0 ms    10 runs
 
Benchmark 2: nix eval -f . hello
  Time (mean ± σ):     366.5 ms ±   4.0 ms    [User: 198.4 ms, System: 53.9 ms]
  Range (min … max):   360.1 ms … 373.4 ms    10 runs
 
Summary
  nix eval -f . hello ran
    1.02 ± 0.03 times faster than nix eval -f ../nixpkgs-before hello

shion:~/Developer/nixpkgs  (empty) (no description set)
❭ hyperfine --warmup 2 'nix eval -f ../nixpkgs-before qemu' 'nix eval -f . qemu'
Benchmark 1: nix eval -f ../nixpkgs-before qemu
  Time (mean ± σ):     614.5 ms ±  32.7 ms    [User: 356.0 ms, System: 82.5 ms]
  Range (min … max):   581.5 ms … 697.6 ms    10 runs
 
Benchmark 2: nix eval -f . qemu
  Time (mean ± σ):     597.6 ms ±  16.3 ms    [User: 354.9 ms, System: 79.7 ms]
  Range (min … max):   569.3 ms … 616.3 ms    10 runs
 
Summary
  nix eval -f . qemu ran
    1.03 ± 0.06 times faster than nix eval -f ../nixpkgs-before qemu

shion:~/Developer/nixpkgs  (empty) (no description set)
❭ hyperfine --warmup 2 'nix eval -f ../nixpkgs-before qt6.qtwebengine' 'nix eval -f . qt6.qtwebengine'
Benchmark 1: nix eval -f ../nixpkgs-before qt6.qtwebengine
  Time (mean ± σ):     671.2 ms ±  19.0 ms    [User: 398.6 ms, System: 89.0 ms]
  Range (min … max):   644.6 ms … 696.7 ms    10 runs
 
Benchmark 2: nix eval -f . qt6.qtwebengine
  Time (mean ± σ):     635.8 ms ±  14.7 ms    [User: 389.9 ms, System: 80.5 ms]
  Range (min … max):   624.0 ms … 663.2 ms    10 runs
 
Summary
  nix eval -f . qt6.qtwebengine ran
    1.06 ± 0.04 times faster than nix eval -f ../nixpkgs-before qt6.qtwebengine
```

(This is on `aarch64-darwin`.)
