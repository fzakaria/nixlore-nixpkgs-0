From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Mon, 15 Jun 2026 01:20:13 +0000
Message-ID: <528074.c4703760748@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#issuecomment-4703760748
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Testing evaluation performance on rustc itself:
> 
> ```shell
> ❯ hyperfine -N --warmup 50 --runs 50 "nix eval --expr '(import ./. {}).rustPackages.rustc.outPath' --impure"
> 
> # before
> Benchmark 1: nix eval --expr '(import ./. {}).rustPackages.rustc.outPath' --impure
>   Time (mean ± σ):     567.5 ms ±  18.7 ms    [User: 342.3 ms, System: 111.1 ms]
>   Range (min … max):   540.2 ms … 608.4 ms    50 runs
> 
> # after
> Benchmark 2: nix eval --expr '(import ./. {}).rustPackages.rustc.outPath' --impure
>   Time (mean ± σ):     611.3 ms ±  16.6 ms    [User: 371.2 ms, System: 119.0 ms]
>   Range (min … max):   590.4 ms … 675.6 ms    50 runs
> ```
> 
> Fascinatingly, stats seems to actually get _better_ for a package that relies on rust (in this case, git):
> 
> ```shell
> ❯ hyperfine -N --warmup 50 --runs 50 "nix-instantiate --eval -E '(import ./. {}).git.outPath'"
> 
> # before
> Benchmark 1: nix-instantiate --eval -E '(import ./. {}).git.outPath'
>   Time (mean ± σ):     446.9 ms ±   5.2 ms    [User: 352.9 ms, System: 90.8 ms]
>   Range (min … max):   433.5 ms … 462.4 ms    50 runs
> 
> # after
> Benchmark 2: nix-instantiate --eval -E '(import ./. {}).git.outPath'
>   Time (mean ± σ):     424.8 ms ±   5.5 ms    [User: 336.8 ms, System: 85.4 ms]
>   Range (min … max):   415.8 ms … 450.8 ms    50 runs
> ```
> 
> I ran this multiple times to make sure I wasn't crazy. Possible that the hallucination machine fucked up here. Anyways, I defer to other people's concerns - I just wanted to make sure that if merged, this wouldn't cause a large eval regression.

Thanks for the perf benchmarks, always helpful for large changes to core packages like this.
