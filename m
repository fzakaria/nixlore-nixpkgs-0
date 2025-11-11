From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/relase-cuda.nix: drop 'variant' argument
Date: Tue, 11 Nov 2025 23:18:02 +0000
Message-ID: <460680.c3519093280@nixpkgs.nixlore.dev>
In-Reply-To: <460680@nixpkgs.nixlore.dev>
References: <460680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460680#issuecomment-3519093280
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following is meant to ensure we're on the same page.

The purpose of this jobset was to enumerate "the stuff that needs to be built to test the GPU support". This "stuff" is more or less the same for CUDA and ROCm, and likely will be the same for any future coprocessors we might support in Nixpkgs. This includes:

- the discovery of what's currently referred to as `gpuChecks`;
- the adjustment of the attribute- or system-naming scheme, compared to `release-lib`, to support enumerating sets of target GPU architectures and/or enumerating alternative `config`s;
- coincidentally, a list of packages like "torch" whose build statuses are also important health markers and which we also want to keep cached.

This last item is only a thing because neither Nix nor Hydra are particularly high-quality pieces of software, and because the current Nixpkgs architecture does not prevent unnecessary mass rebuilds.

The second item is also maybe a hidden "it's not `config` it's `hostPlatform`" side-quest. One thing is certain, which is that whatever you end up writing is inherently generic over "cuda".

As to whether "clean up" `release-cuda.nix` prior to "refactoring", which will almost certainly introduce the logic anticipated (but not really implemented) by this flag, possibly with a different interface: idk, idc. I see no sense in it, but your workflow is probably different from mine, so do as you see fit?
