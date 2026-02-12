From: "francois-caddet" <francois-caddet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocm-runtime: backport CWSR/stack kernel discovery patch
Date: Thu, 12 Feb 2026 17:39:50 +0000
Message-ID: <489098.c3892383353@nixpkgs.nixlore.dev>
In-Reply-To: <489098@nixpkgs.nixlore.dev>
References: <489098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489098#issuecomment-3892383353
X-GitHub-Login: francois-caddet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the correct way to limit the build to my gpu architecture?
Until v7.x I had an overlay like follows:

```nix
(super: prev: {rocmPackages = rocmPackages.gfx1151;})
```

But it's not working anymore.
I'm not sure that was the good way to do anyway ;)
I just tried with `nixpkgs.config.gpuTargets = ["gfx1151"];` and I don't see any changes (e.g.: hipblaslt is still building for every architectures)

Sorry, it's not the best place for this question. But if I can limit the build to the architucture I'm interested and the only one I have, I'll be able to try this patch sooner :)

Thanks for your help.
