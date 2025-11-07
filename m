From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: Add `cuda_nvcc` to buildDeps if building with cuda.
Date: Fri, 07 Nov 2025 22:29:31 +0000
Message-ID: <459164.c3505247100@nixpkgs.nixlore.dev>
In-Reply-To: <459164@nixpkgs.nixlore.dev>
References: <459164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459164#issuecomment-3505247100
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of adding it to `buildInputs`, would you mind changing the line in `configureFlags` to

```nix
++ lib.optionals enableCuda [ "--with-cuda=${cudaPackages.cuda_nvcc}" ]
```

other than that, looks good!
