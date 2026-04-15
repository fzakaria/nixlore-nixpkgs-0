From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Wed, 15 Apr 2026 18:30:48 +0000
Message-ID: <510296.rc3088590474@nixpkgs.nixlore.dev>
In-Reply-To: <510296.rc3088556220@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev> <510296.rc3088556220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#discussion_r3088590474
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
> @@ -1,58 +1,40 @@
> [...]
> +    longDescription = "Drop-in replacement for golint. Revive provides a framework for development of custom rules, and lets you define a strict preset for enhancing your development & code review processes";
>      homepage = "https://revive.run";
> +    downloadPage = "https://github.com/mgechev/revive";
>      license = lib.licenses.mit;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ andrewfield ];
> +    mainProgram = "revive";
> +    platforms = lib.platforms.linux;

The attribute `meta.platforms` is set to the default go platforms by `buildGoModule`. Since the package [built fine](https://hydra.nixos.org/job/nixpkgs/unstable/revive.aarch64-darwin) before on `darwin` it 
probbaly shouldn't be removed.


https://github.com/NixOS/nixpkgs/blob/3da2922a907d285ff3d82bc7654f0ae483ad1b0f/pkgs/build-support/go/module.nix#L406-L410
