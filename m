From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swtpm: 0.10.1 -> 0.10.1-unstable-2026-05-06
Date: Tue, 19 May 2026 14:25:11 +0000
Message-ID: <521941.rc3267057158@nixpkgs.nixlore.dev>
In-Reply-To: <521941.rc3266857261@nixpkgs.nixlore.dev>
References: <521941@nixpkgs.nixlore.dev> <521941.rc3266857261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521941#discussion_r3267057158
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
> @@ -65,15 +63,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    gmp
>      gnutls
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
> -    fuse
> +    fuse3
>      libseccomp
>    ];

As long as we have the alias in `all-packages.nix` and no written guidelines, no.
And imo the logic in `all-packages.nix` makes sense. Afaiui there is never a scenario in which you would want the non-stub fuse on darwin, at which point having a global condition is better.
