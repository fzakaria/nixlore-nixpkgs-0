From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: 25.1.7 -> 25.2.0
Date: Fri, 18 Jul 2025 08:48:53 +0000
Message-ID: <425843.rc2215449420@nixpkgs.nixlore.dev>
In-Reply-To: <425843.patch.ed269e9fcddd@nixpkgs.nixlore.dev>
References: <425843@nixpkgs.nixlore.dev> <425843.patch.ed269e9fcddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425843#discussion_r2215449420
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -44,62 +44,53 @@
> [...]
> -          # Requires ATOMIC_INT_LOCK_FREE == 2.
> -          "virtio"
> -        ]
> -    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
> +      "asahi" # Apple AGX
>        "broadcom" # Broadcom VC5 (Raspberry Pi 4, aka V3D)
>        "freedreno" # Qualcomm Adreno (all Qualcomm SoCs)
> +      # "gfxstream" # Android virtualized GPU, breaks on some targets, doesn't seem useful?

I expect this might be useful to me in future, actually, but fine to do the work to enable it then.
