From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Fri, 19 Sep 2025 15:58:02 +0000
Message-ID: <444217.rc2363424446@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2363424446
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +  env = {
> +    # smallvec: error[E0554]: `#![feature]` may not be used on the stable release channel
> +    RUSTC_BOOTSTRAP = 1;
> +    # inari: error: RUSTFLAGS='-Ctarget-cpu=haswell' or later is required.
> +    # add -lblas to fix linking error regarding the function cblas_dgemm (bug of flint maybe???)
> +    RUSTFLAGS = "-C target-cpu=haswell -lblas";

You cannot write `target-cpu=haswell` and also write `lib.platforms.all`.
