From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fsl-avwutils: init at 2209.6
Date: Wed, 06 May 2026 19:09:32 +0000
Message-ID: <510067.rc3196826151@nixpkgs.nixlore.dev>
In-Reply-To: <510067.patch.02c92da4fdbd@nixpkgs.nixlore.dev>
References: <510067@nixpkgs.nixlore.dev> <510067.patch.02c92da4fdbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510067#discussion_r3196826151
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsl-armawrap/package.nix b/pkgs/by-name/fs/fsl-armawrap/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    fsl-base
> +    armadillo
> +  ];
> +
> +  buildPhase = ''

Best to move these environment variables to `env` rather than override buildPhase here. (Note that when overriding a phase, the pre- and post-phase hooks should be run.)

Also, it looks like the necessary `env` is the same in each case, so consider defining and `inherit`ing it via `fsl-base` or similar.
