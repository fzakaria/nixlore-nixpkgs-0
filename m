From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linux
Date: Thu, 25 Sep 2025 17:50:53 +0000
Message-ID: <437788.c3335249535@nixpkgs.nixlore.dev>
In-Reply-To: <437788@nixpkgs.nixlore.dev>
References: <437788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437788#issuecomment-3335249535
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, I've updated to c48249e0801c5cc14d250c803318d43d5ea358dd on my base VM and made two new clean clones, A and B.

## A

1. `nix-build -A linux i686.nix`
    * Result: `error: option not set correctly: HIGHMEM4G (wanted 'y', got 'n')`
2. `nix-build -A linux --cores 1 i686.nix`
    * Result: `error: option not set correctly: HIGHMEM4G (wanted 'y', got 'n')`

## B

1. `nix-build -A linux --cores 1 i686.nix`
    * Result: `building '/nix/store/gpb83v8arz31ydrdsr87sq4sqkjsk8p8-linux-6.12.49.drv'...`
2. (pending)

I am posting this while the kernel is still compiling. I expect that to succeed, now as linux-config has been built. Actually, I've interrupted and re-started the build and it proves the latter saying:

```
this derivation will be built:
  /nix/store/gpb83v8arz31ydrdsr87sq4sqkjsk8p8-linux-6.12.49.drv
building '/nix/store/gpb83v8arz31ydrdsr87sq4sqkjsk8p8-linux-6.12.49.drv'...
```

Same output (and hash) for `nix-build -A linux i686.nix`. So, after that build finishes, I don't expect a subsequent nix-build to do anything because linux will have been already built by then.
