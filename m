From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lixPackageSets.*.,}npb: init at 0-unstable-2026-07-27
Date: Wed, 05 Aug 2026 10:44:25 +0000
Message-ID: <546792.rc3719914874@nixpkgs.nixlore.dev>
In-Reply-To: <546792.patch.004056d165e3@nixpkgs.nixlore.dev>
References: <546792@nixpkgs.nixlore.dev> <546792.patch.004056d165e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546792#discussion_r3719914874
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  symlinkJoin,
> +  makeWrapper,
> +  npb-unwrapped,
> +
> +  git,
> +  net-tools,
> +  nix,
> +  nix-eval-jobs,

Worth noting that we'll probably need to wait for #542739 to get reverted, because of NixOS/nix-eval-jobs#425. I've opened #549499 in case that helps move things along.

We want Nix 2.35 anyways because its [lazy source copying](https://github.com/NixOS/nix/blob/2.35.1/doc/manual/source/release-notes/rl-2.35.md) makes a 100x difference in how much disk space `npb` uses per Nixpkgs commit.
