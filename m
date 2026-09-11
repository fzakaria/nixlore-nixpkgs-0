From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/cuda: document third-party pre-built CUDA binary cache
Date: Fri, 11 Sep 2026 03:52:03 +0000
Message-ID: <561684.rc3985769797@nixpkgs.nixlore.dev>
In-Reply-To: <561684.rc3985747525@nixpkgs.nixlore.dev>
References: <561684@nixpkgs.nixlore.dev> <561684.rc3985747525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561684#discussion_r3985769797
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -47,6 +47,27 @@ Certain CUDA capabilities are not targeted by default, including capabilities be
> [...]
> +
> +Flox is [one of the providers](https://discourse.nixos.org/t/nix-flox-nvidia-opening-up-cuda-redistribution-on-nix/69189) that NVIDIA works with to redistribute CUDA libraries and runtime packages. Flox also distributes PyTorch, MAGMA, and other CUDA-enabled packages whose Nix store closures include proprietary NVIDIA software. This agreement allows Flox to publish pre-built store paths that are not normally available from `cache.nixos.org`.
> +
> +Flox builds the [release-cuda jobset](https://github.com/nixos/nixpkgs/blob/master/pkgs/top-level/release-cuda.nix) and pushes the store paths to its public binary cache.
> +
> +| | |
> +| --- | --- |
> +| Cache URL | `https://cache.flox.dev` |

nix-community isn't supposed to be building and caching cuda anymore, CC @zowoq . The cuda team also has http://cache.nixos-cuda.org/ but it is not meant for public consumption and only supposed to be used for Nixpkgs development (the Nixpkgs CUDA team). At this time, cache.flox.dev is the only official cache that has NVIDIA's blessing to redistribute prebuilt nvidia packages to consumers.
