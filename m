From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf-unwrapped-147.0-1
Date: Wed, 28 Jan 2026 17:36:52 +0000
Message-ID: <482250.c3812799531@nixpkgs.nixlore.dev>
In-Reply-To: <482250@nixpkgs.nixlore.dev>
References: <482250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482250#issuecomment-3812799531
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again,

By now I was able to do some ~10 full builds with different settings. I also captured metrics in prometheus for those.
I will probably edit this comment in place later to add more details at some later point.
But for now I'd like to share the most promising combination of settings I found so far.

Machine: Ryzen 5950X, 64GB Ram - I quieted the machine down somewhat for those tests but it still had a baseline memory usage of around ~10GB. The builds were in no way throttled/jobs limited.

Remember, in the screenshots below, to kinda subtract 10GB ram.
Of the below scenarios I've done 2 runs each so far and the numbers are relatively stable. I have also dabbled around a bit with disabling PGO and other things, but so far not conclusive. Also, note that I ran those builds with `time` and used that for the runtimes because I did not always have time to watch and annotate the graphs at the end of the jobs.

TLDR: Debug symbols + full LTO are a giant memory hog. Just dropping the symbols already helps a lot. But switching to thinlto reduces the average memory use and cuts down runtime.

According to the [Gentoo Firefox benchmarking](https://wiki.gentoo.org/wiki/Project:Mozilla/Firefox_Benchmarks_2025_Q1) this would only lose some ~7% of "performance", in practice most likely imperceptible. I think it's worth trying no-debug+thinlto as it's reasonable nixpkgs CI to not deliver the most crazy builds like what mozilla can afford and a "smoother" and lower on average memory consumption and 20min shorter runtime would benefit our infra.

## Vanilla build:

https://github.com/user-attachments/assets/1989360f-51a0-4315-8a58-320045fd278e

Runtime: ~1h30min
Peak ram: ~45GB

## Just no debug symbols

https://github.com/user-attachments/assets/f73aead2-f784-4479-aa75-c02c069220cb

Runtime: ~1h10min
Peak RAM: 16GB
```
librewolf-unwrapped = super.librewolf-unwrapped.overrideAttrs (old: {
  configureFlags = old.configureFlags ++ [
    "--disable-debug"
    "--disable-debug-symbols"
  ];
  separateDebugInfo = false;
});
```
## No debug symbols and thinlto,cross

https://github.com/user-attachments/assets/8ead2ac2-6299-4b05-83ee-b133fdb7e21d

Runtime: ~50mins
Peak RAM: ~16GB
```
librewolf-unwrapped = super.librewolf-unwrapped.overrideAttrs (old: {
  configureFlags = old.configureFlags ++ [
    "--disable-debug"
    "--disable-debug-symbols"
    "--enable-lto=thin,cross"
  ];
  separateDebugInfo = false;
});
```
