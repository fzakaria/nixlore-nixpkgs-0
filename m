From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.jax (with CUDA)
Date: Thu, 25 Sep 2025 18:11:07 +0000
Message-ID: <445824.c3335312262@nixpkgs.nixlore.dev>
In-Reply-To: <445824@nixpkgs.nixlore.dev>
References: <445824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445824#issuecomment-3335312262
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I just tried and built successfully using your command:
```
❯ nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/659e1897c70b112dee2ca33c96390c4c4ae1130b.tar.gz --expr 'with import <nixpkgs> { config = { allowUnfree = true; cudaSupport = true; }; }; python312Packages.jax'
...
/nix/store/2zcvrv70y46jn2ncwmggcz9ivzg5ah1p-python3.12-jax-0.7.2

skainswo in 🌐 skainswo in ~ took 49m13s
❯
```
I'm running AMD EPYC 7B13 with 120gb RAM. is there anything noteworthy about your setup that we may not be accounting for yet?
