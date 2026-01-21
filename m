From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf-unwrapped-147.0-1
Date: Wed, 21 Jan 2026 11:53:59 +0000
Message-ID: <482250.c3777690407@nixpkgs.nixlore.dev>
In-Reply-To: <482250@nixpkgs.nixlore.dev>
References: <482250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482250#issuecomment-3777690407
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dirty workaround: use nixos-unstable. enable cudaSupport and get librewolf with cuda from cuda binary cache  https://wiki.nixos.org/wiki/CUDA#Setting_up_CUDA_Binary_Cache
```nix
  nix.settings = {
    substituters = [
      "https://cache.nixos-cuda.org"
    ];
    trusted-public-keys = [
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    ];
  };

nixpkgs.config.cudaSupport  = true;
```
